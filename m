From: "ZappD0S" <ZappD0S@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feynman: init at 0.5.92
Date: Thu, 26 Nov 2026 17:45:50 +0000
Message-ID: <593648.rc4711872116@nixpkgs.nixlore.dev>
In-Reply-To: <593648.rc4711426441@nixpkgs.nixlore.dev>
References: <593648@nixpkgs.nixlore.dev> <593648.rc4711426441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593648#discussion_r4711872116
X-GitHub-Login: ZappD0S
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126174550.fQhWfjXznhI2hqZUUJPTiVIa3XuPJihCPlcGAkU7QvY@z>

> diff --git a/pkgs/by-name/fe/feynman/package.nix b/pkgs/by-name/fe/feynman/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [
> +    writableTmpDirAsHomeHook
> +    versionCheckHook
> +  ];
> +  versionCheckKeepEnvironment = [ "HOME" ];
> +  versionCheckProgram = "${placeholder "out"}/bin/feynman";
> +  versionCheckProgramArg = "--version";

Ok, removed.
