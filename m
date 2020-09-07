From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sigal: 2.0 -> 2.1
Date: Mon, 07 Sep 2020 19:25:51 +0000
Message-ID: <88759.rc484550774@nixpkgs.nixlore.dev>
In-Reply-To: <88759.patch.81fc80a56255@nixpkgs.nixlore.dev>
References: <88759@nixpkgs.nixlore.dev> <88759.patch.81fc80a56255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88759#discussion_r484550774
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sigal/default.nix b/pkgs/applications/misc/sigal/default.nix
> @@ -1,14 +1,16 @@
> -{ lib, python3Packages, ffmpeg_3 }:
> +{ lib, python3Packages, pythonAtLeast, ffmpeg }:

You're still referring to `ffmpeg_3` down in `makeWrapperArgs` which is causing this to fail.

Also you don't need the `pythonAtLeast` arg here anymore.
