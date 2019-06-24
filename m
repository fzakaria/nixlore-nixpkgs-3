From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VLC needs libaacs for encrypted Blu Ray
Date: Mon, 24 Jun 2019 14:40:38 +0000
Message-ID: <63641.c505039827@nixpkgs.nixlore.dev>
In-Reply-To: <63641@nixpkgs.nixlore.dev>
References: <63641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63641#issuecomment-505039827
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`callPackage` is used with path not package. And there is no need to call it again.

Your overlay solution is pretty spot on. You can do it in `configuration.nix` too.

```nix
let
  libbluray = pkgs.libbluray.override {
    withAACS = true;
    withBDPlus = true;
  };
  vlc = pkgs.vlc.override { inherit libbluray; };
in
{
  environment.systemPackages = [ vlc ];
}
```

or overlay vlc with AACS support limited to its bluray dependency:

```nix
  nixpkgs.overlays = [
    (self: super: {
      vlc = super.vlc.override {
        libbluray = super.libbluray.override {
          withAACS = true;
          withBDplus = true;
        };
      };
    })
  ];
```

It is mostly about what one prefers: cleaner configuration with overlays or having the overrides immediately obvious when reading configuration.
