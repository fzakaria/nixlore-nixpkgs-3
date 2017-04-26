From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Cross binutils
Date: Wed, 26 Apr 2017 13:06:43 +0000
Message-ID: <25232.rc113445547@nixpkgs.nixlore.dev>
In-Reply-To: <25232.rc113371931@nixpkgs.nixlore.dev>
References: <25232@nixpkgs.nixlore.dev> <25232.rc113371931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25232#discussion_r113445547
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
> @@ -14,7 +14,7 @@ let
>        float = "soft";
>        withTLS = true;
>        libc = "glibc";
> -      platform = lib.systems.platforms.sheevaplug;
> +      platform = pkgsNoParams.platforms.sheevaplug;

Ah all my rebasing runs the risk of stuff like this. Good catch.
