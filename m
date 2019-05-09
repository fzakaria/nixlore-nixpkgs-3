From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mupdf: 1.14.0 -> 1.15.0
Date: Thu, 09 May 2019 21:49:06 +0000
Message-ID: <61196.rc282679158@nixpkgs.nixlore.dev>
In-Reply-To: <61196.patch.e6a7b7f0d572@nixpkgs.nixlore.dev>
References: <61196@nixpkgs.nixlore.dev> <61196.patch.e6a7b7f0d572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61196#discussion_r282679158
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
> @@ -14,24 +14,17 @@ let
> [...]
> -      {
> -          name = "CVE-2018-18662";
> -          url = "http://git.ghostscript.com/?p=mupdf.git;a=patch;h=164ddc22ee0d5b63a81d5148f44c37dd132a9356";
> -          sha256 = "1jkzh20n3b854871h86cy5y7fvy0d5wyqy51b3fg6gj3a0jqpzzd";
> -      }
> -    )]
> -    ++ stdenv.lib.optional (!stdenv.isDarwin) ./mupdf-1.14-shared_libs.patch
> +    stdenv.lib.optional (!stdenv.isDarwin) ./mupdf-1.14-shared_libs.patch

Checked the makefile and this patch is still valid & needed for 1.15
