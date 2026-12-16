From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zasper: init at 2.3.1
Date: Wed, 16 Dec 2026 15:02:28 +0000
Message-ID: <598685.rc4948003377@nixpkgs.nixlore.dev>
In-Reply-To: <598685.patch.707b6f7e2278@nixpkgs.nixlore.dev>
References: <598685@nixpkgs.nixlore.dev> <598685.patch.707b6f7e2278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598685#discussion_r4948003377
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216150228.LHFlO-qHnEgcJvWZvg0UvSVDyZy7v1eMnVp6j0ysAks@z>

> diff --git a/pkgs/by-name/za/zasper/package.nix b/pkgs/by-name/za/zasper/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    "-s"
> +    "-X main.version=${finalAttrs.version}"
> +    "-X main.installMethod=nix"
> +  ];
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";

that's the default for `versionCheckProgramArg`, so, you don't need it.
