From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add lib.kernel
Date: Fri, 11 Oct 2019 12:36:54 +0000
Message-ID: <70157.c541046439@nixpkgs.nixlore.dev>
In-Reply-To: <70157@nixpkgs.nixlore.dev>
References: <70157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70157#issuecomment-541046439
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for instance one can try to build a kernel with a configuration supposed to be checked by nixpkgs (module support is mandatory):
```
  kernel0 = (pkgs.linux_latest.override {
    structuredExtraConfig = { MODULES.tristate = "n"; };
  });

  kernel1 = (pkgs.linux_latest.override {
    extraConfig = ''
      MODULES n
    '';
  });
```
yet none of it is checked by nixpkgs, it just fails building. But for an option that doesn't break the build, it could easily go unnoticed. 

There are multiple issues that show that kernel configuration checks could be useful
- https://github.com/NixOS/nixpkgs/pull/6296
- https://github.com/NixOS/nixpkgs/issues/56102
- https://github.com/NixOS/nixpkgs/issues/3982
- and several others for containers/virtualization etc.
