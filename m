From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] optee: 4.7.0 -> 4.11.0, add riscv support
Date: Mon, 14 Dec 2026 00:30:42 +0000
Message-ID: <602133.rc4907125721@nixpkgs.nixlore.dev>
In-Reply-To: <602133.patch.dbcb63ce61b3@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev> <602133.patch.dbcb63ce61b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133#discussion_r4907125721
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214003042.-rCPLW8o4XPfCVAp6nxsmC8b1NY2FYsf167yAG3dsec@z>

> diff --git a/pkgs/by-name/op/optee-test/package.nix b/pkgs/by-name/op/optee-test/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  nix-update-script,
> +  openssl,
> +  optee-client,
> +  opteeQemuAarch64,
> +  pkgsBuildBuild,
> +  stdenv,
> +  symlinkJoin,
> +  taDevKit ? opteeQemuAarch64.devkit,

```nix
  taDevKit ? opteeQemuAarch64.devkit,
```

I decided to avoid per-platform optee-test build, let it be overrideable easily
