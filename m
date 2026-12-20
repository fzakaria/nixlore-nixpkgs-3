From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsx: fix missing package.json
Date: Sun, 20 Dec 2026 04:04:43 +0000
Message-ID: <604914.rc4991298477@nixpkgs.nixlore.dev>
In-Reply-To: <604914.patch.ca208db7e09b@nixpkgs.nixlore.dev>
References: <604914@nixpkgs.nixlore.dev> <604914.patch.ca208db7e09b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604914#discussion_r4991298477
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220040443.u5nyQCC4e3vtbNHHp5bkKtOOd6mphOEGp31K09RY7z8@z>

> diff --git a/pkgs/by-name/ts/tsx/package.nix b/pkgs/by-name/ts/tsx/package.nix
> @@ -101,6 +101,11 @@ stdenv.mkDerivation (finalAttrs: {
>      versionCheckHook
>    ];
>    doInstallCheck = true;
> +  # testing just `--version` misses a broken loader
> +  postInstallCheck = ''
> +    echo 'console.log("ok" as string)' > test.ts

Please use `mktemp` here. I'd like to avoid creating files in build dir.
