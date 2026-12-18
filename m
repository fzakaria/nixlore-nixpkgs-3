From: "chakany" <chakany@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: don't install test suite artifacts
Date: Fri, 18 Dec 2026 11:05:33 +0000
Message-ID: <603233.rc4976521296@nixpkgs.nixlore.dev>
In-Reply-To: <603233.rc4973380889@nixpkgs.nixlore.dev>
References: <603233@nixpkgs.nixlore.dev> <603233.rc4973380889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603233#discussion_r4976521296
X-GitHub-Login: chakany
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
> @@ -284,6 +284,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    ''
>    + lib.optionalString (!finalAttrs.purgeNixReferences) ''
> +    rm -f src/runtime/embedcore-sbcl src/runtime/wrappedcore.o

Hm, I do like the idea behind this approach. I'll test it.
