From: "NotHr" <NotHr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zasper: init at 2.3.1
Date: Wed, 16 Dec 2026 15:59:44 +0000
Message-ID: <598685.rc4948926930@nixpkgs.nixlore.dev>
In-Reply-To: <598685.rc4947988661@nixpkgs.nixlore.dev>
References: <598685@nixpkgs.nixlore.dev> <598685.rc4947988661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598685#discussion_r4948926930
X-GitHub-Login: NotHr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216155944.W_qiV4M_baQeSLDtwXmuc2Oj5hkSHkqBqV8g3ErdzM0@z>

> diff --git a/pkgs/by-name/za/zasper/package.nix b/pkgs/by-name/za/zasper/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  ];
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";
> +
> +  passthru = {
> +    inherit (finalAttrs) ui;

The Go binary embeds ui/build (spa.go uses go:embed) so the frontend has to be built first and copied in before the Go build. I kept it in passthru so nix-update --subpackage=ui can bump the npmDepsHash too. It also lets you build just the UI with nix-build -A zasper.ui.
