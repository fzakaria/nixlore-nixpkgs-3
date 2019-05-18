From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcptrace: init at 6.6.7
Date: Sat, 18 May 2019 14:59:51 +0000
Message-ID: <56160.rc285345297@nixpkgs.nixlore.dev>
In-Reply-To: <56160.patch.204377b03119@nixpkgs.nixlore.dev>
References: <56160@nixpkgs.nixlore.dev> <56160.patch.204377b03119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56160#discussion_r285345297
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tcptrace/default.nix b/pkgs/tools/networking/tcptrace/default.nix
> @@ -0,0 +1,49 @@
> +{ stdenv, fetchurl, libpcap }:
> +let

Thanks for your PR, some nitpicks though:
I really dislike this indentation, which results in a lot of diff noise if an attribute gets changed.
also Why is most of this inside a let and not inside the mkDerivation itself? having it inside a let makes it harder to override with overrideAttrs imho
