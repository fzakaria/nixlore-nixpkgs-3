From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: enable sha2 and pbkdf2 modules
Date: Wed, 29 Apr 2020 00:13:54 +0000
Message-ID: <79286.rc416999318@nixpkgs.nixlore.dev>
In-Reply-To: <79286.rc416983905@nixpkgs.nixlore.dev>
References: <79286@nixpkgs.nixlore.dev> <79286.rc416983905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79286#discussion_r416999318
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
> @@ -51,9 +64,12 @@ stdenv.mkDerivation rec {
>  
>      rm -rf $out/var
>      rm -r libraries/*/.libs
> +    rm -r contrib/slapd-modules/passwd/*/.libs

There is a comment just above explaining it, which I'm naively following. Maybe this can be changed now that https://github.com/NixOS/patchelf/pull/98 has been merged.
