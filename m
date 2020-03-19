From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.03] virtualbox: 6.0.14 -> 6.1.4
Date: Thu, 19 Mar 2020 15:32:38 +0000
Message-ID: <82693.c601246064@nixpkgs.nixlore.dev>
In-Reply-To: <82693@nixpkgs.nixlore.dev>
References: <82693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82693#issuecomment-601246064
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the right way to load these changes in my /etc/nixos/configuration.nix so I can give it a try?

You can add an overlay like this to your `configuration.nix`:

```nix
nixpkgs.overlays = [
  (
    self: super:
      let
        repo = self.fetchFromGitHub rec {
          owner = "NixOS";
          repo = "nixpkgs";
          name = "nixpkgs-${rev}";
          rev = "b3323db";
          sha256 = "1yir0k2kv3daa6cnzyscwxk89dxazwbc6ja0z5m60qjiv632007r";
        };
      in {
        virtualbox = self.libsForQt5.callPackage "${repo}/pkgs/applications/virtualization/virtualbox" {
          stdenv = self.stdenv_32bit;
          inherit (self.gnome2) libIDL;
        };
        virtualboxExtpack = self.callPackage "${repo}/pkgs/applications/virtualization/virtualbox/extpack.nix" {};
      }
  )
];
```

This overrides virtualbox, the extension pack and all builds derived from them like `virtualboxWithExtpack`.
