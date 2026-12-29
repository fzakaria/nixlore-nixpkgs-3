From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unsynapsed: init at 0.6.0
Date: Tue, 29 Dec 2026 20:38:07 +0000
Message-ID: <608687.rc5090864879@nixpkgs.nixlore.dev>
In-Reply-To: <608687.patch.5114e68f0a2c@nixpkgs.nixlore.dev>
References: <608687@nixpkgs.nixlore.dev> <608687.patch.5114e68f0a2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608687#discussion_r5090864879
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229203807.uTIps6OHYeKRsK4Kr9mLHka28JyeUL6MdeAshsWIw2g@z>

> diff --git a/pkgs/by-name/un/unsynapsed/package.nix b/pkgs/by-name/un/unsynapsed/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +  ];
> +  runtimeLibPath = lib.makeLibraryPath runtimeLibs;
> +in
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "unsynapsed";
> +  version = "0.6.0";
> +
> +  strictDeps = true;

```suggestion

```
This is default in `buildRustPackage`
