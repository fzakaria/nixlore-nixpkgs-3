From: "notpeelz" <notpeelz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] improve obs-v4l2sink
Date: Wed, 22 Apr 2020 06:03:45 +0000
Message-ID: <85690.rc412693801@nixpkgs.nixlore.dev>
In-Reply-To: <85690.patch.f2211de99ebd@nixpkgs.nixlore.dev>
References: <85690@nixpkgs.nixlore.dev> <85690.patch.f2211de99ebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85690#discussion_r412693801
X-GitHub-Login: notpeelz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/v4l2sink.nix b/pkgs/applications/video/obs-studio/v4l2sink.nix
> @@ -1,42 +1,49 @@
> [...]
> +, qt5
> +, obs-studio
> +}:
>  
> -stdenv.mkDerivation {
> -  pname = "obs-v4l2sink-unstable";
> -  version = "20181012";
> +stdenv.mkDerivation rec {

This should probably be `mkDerivation` (fed by the argset) if `libsForQt5.callPackage` is used, although I'm not sure if `libsForQt5.callPackage` is necessary in the first place.

Thoughts?
