From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdesktop: enable darwin support without libgssglue and credssp
Date: Wed, 17 Apr 2019 21:45:23 +0000
Message-ID: <58941.rc276446574@nixpkgs.nixlore.dev>
In-Reply-To: <58941.patch.fcede9bbf099@nixpkgs.nixlore.dev>
References: <58941@nixpkgs.nixlore.dev> <58941.patch.fcede9bbf099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58941#discussion_r276446574
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/rdesktop/default.nix b/pkgs/applications/networking/remote/rdesktop/default.nix
> @@ -11,18 +11,18 @@ stdenv.mkDerivation (rec {
>    };
>  
>    nativeBuildInputs = [pkgconfig];
> -  buildInputs = [openssl libX11 libgssglue];
> +  buildInputs = [openssl libX11] ++ (if stdenv.isDarwin then [] else [libgssglue]);

```suggestion
  buildInputs = [openssl libX11]
    ++ stdenv.lib.optional stdenv.isDarwin libgssglue];
```
