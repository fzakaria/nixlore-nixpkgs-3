From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage: use fix' to allow deep overriding of `pkgs` from within Nixpkgs
Date: Fri, 20 Jul 2018 00:33:46 +0000
Message-ID: <43828.c406454143@nixpkgs.nixlore.dev>
In-Reply-To: <43828@nixpkgs.nixlore.dev>
References: <43828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43828#issuecomment-406454143
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will also note that this `overrideWith` logic can be used to replace all inner fix-points for pythonPackages, emacsPackages, and so on ...

```nix
self: super:

{
  pythonPackagesRaw = {
    foo = callPackages import ./foo.nix {};
    bar = callPackages import ./bar.nix {};
    baz = callPackages import ./baz.nix {};
  };

  python27Packages =
    let scope = self.python27Packages // { python = self.python27; }; in
    lib.mapAttrs (n: v: v.overrideWith scope)) pythonPackagesRaw;
  python35Packages =
    let scope = self.python35Packages // { python = self.python35; }; in
    lib.mapAttrs (n: v: v.overrideWith scope)) pythonPackagesRaw;
}
```
