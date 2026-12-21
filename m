From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsx: fix missing package.json
Date: Mon, 21 Dec 2026 03:39:12 +0000
Message-ID: <604914.rc4996723712@nixpkgs.nixlore.dev>
In-Reply-To: <604914.rc4991298477@nixpkgs.nixlore.dev>
References: <604914@nixpkgs.nixlore.dev> <604914.rc4991298477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604914#discussion_r4996723712
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsx/package.nix b/pkgs/by-name/ts/tsx/package.nix
> @@ -101,6 +101,11 @@ stdenv.mkDerivation (finalAttrs: {
>      versionCheckHook
>    ];
>    doInstallCheck = true;
> +  # testing just `--version` misses a broken loader
> +  postInstallCheck = ''
> +    echo 'console.log("ok" as string)' > test.ts

I have come up with another form of test that actually tests the typing of TSX, and it doesn't need to create any files anywhere.
