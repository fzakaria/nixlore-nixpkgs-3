From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitstatus: Fix build of the internally used libgit2 fork
Date: Thu, 12 Mar 2020 10:23:49 +0000
Message-ID: <82373.rc391524808@nixpkgs.nixlore.dev>
In-Reply-To: <82373.rc391461394@nixpkgs.nixlore.dev>
References: <82373@nixpkgs.nixlore.dev> <82373.rc391461394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82373#discussion_r391524808
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/gitstatus/romkatv_libgit2.nix b/pkgs/applications/version-management/git-and-tools/gitstatus/romkatv_libgit2.nix
> @@ -2,13 +2,15 @@
> [...]
>  libgit2.overrideAttrs (oldAttrs: {
>    cmakeFlags = oldAttrs.cmakeFlags ++ [
> +    "-DBUILD_CLAR=OFF"
> +    "-DBUILD_SHARED_LIBS=OFF"
> +    "-DREGEX_BACKEND=builtin"
>      "-DUSE_BUNDLED_ZLIB=ON"
> +    "-DUSE_HTTPS=OFF"
> +    "-DUSE_HTTP_PARSER=builtin"

Done!
