From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox developer edition package runs as "firefox"
Date: Sun, 03 Dec 2017 16:55:05 +0000
Message-ID: <30905.c348795714@nixpkgs.nixlore.dev>
In-Reply-To: <30905@nixpkgs.nixlore.dev>
References: <30905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30905#issuecomment-348795714
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Put this into your Nixpkgs config (`~/.config/nixpkgs/config.nix`):
```nix
{
  packageOverrides = pkgs: rec {
    my-firefox-esr = pkgs.stdenv.mkDerivation {
      name = "firefox-esr";
      buildCommand = ''
        mkdir -p $out/bin
        ln -s ${pkgs.firefox-esr}/bin/firefox $out/bin/firefox-esr
      '';
    };
  };
}
```
Then install with `nix-env -iA my-firefox-esr` or `nix-env -i firefox-esr`. (Adapt `firefox-esr` to the version you prefer.)
