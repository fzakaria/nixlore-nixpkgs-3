From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove redundant services.dovecot2.package option
Date: Fri, 29 Apr 2016 06:47:26 +0000
Message-ID: <14898.c215639019@nixpkgs.nixlore.dev>
In-Reply-To: <14898@nixpkgs.nixlore.dev>
References: <14898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14898#issuecomment-215639019
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The majority of NixOS services use direct pkgs references (`pkgs.my-pkg`), where `pkgs` is passed as a module argument. This PR could proceed if there was a way to override said pkgs argument on a per-module basis.
For example, it could be something like:

```
  config.my-module.args.pkgs = pkgs.overridePackages (self: super: { foo = super.foo21; });
```

The [module list](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/module-list.nix) would be an attribute set with `my-module = ./services/my-module.nix`; it will be tricky to handle recursion issues.
But until such functionality is available, the option is not redundant, as @hrdinka mentioned.
