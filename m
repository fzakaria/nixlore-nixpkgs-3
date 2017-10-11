From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: disable patch chromium-gn-bootstrap-r14 for version 62
Date: Wed, 11 Oct 2017 09:53:22 +0000
Message-ID: <29941.rc143963180@nixpkgs.nixlore.dev>
In-Reply-To: <29941.patch.8a5b327d790b@nixpkgs.nixlore.dev>
References: <29941@nixpkgs.nixlore.dev> <29941.patch.8a5b327d790b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29941#discussion_r143963180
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

I'm puzzling over how that should be different from the check included with versionRange: https://github.com/NixOS/nixpkgs/pull/29941/commits/8a5b327d790b3c6f12aa3f9754f3bdbbc817b5da#diff-f286bd0559a1a8a82983af7fe0830d69L95
