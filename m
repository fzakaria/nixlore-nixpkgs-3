From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: disable patch chromium-gn-bootstrap-r14 for version 62
Date: Wed, 11 Oct 2017 10:04:08 +0000
Message-ID: <29941.rc143965616@nixpkgs.nixlore.dev>
In-Reply-To: <29941.rc143963180@nixpkgs.nixlore.dev>
References: <29941@nixpkgs.nixlore.dev> <29941.rc143963180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29941#discussion_r143965616
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -133,8 +133,10 @@ let
>        # https://gitweb.gentoo.org/repo/gentoo.git/plain/www-client/chromium/
>        # https://git.archlinux.org/svntogit/packages.git/tree/trunk?h=packages/chromium
>        # for updated patches and hints about build flags
> -      ++ optionals (versionRange "61" "62") [
> +      ++ optionals (versionOlder version "62") [
>        ./patches/chromium-gn-bootstrap-r14.patch

If there is an issue with `versionRange`, please fix that instead of circumventing it. It also functions to warn for outdated patch sets.
