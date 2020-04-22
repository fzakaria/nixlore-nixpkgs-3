From: "notpeelz" <notpeelz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] improve obs-v4l2sink
Date: Wed, 22 Apr 2020 13:00:55 +0000
Message-ID: <85690.rc412960855@nixpkgs.nixlore.dev>
In-Reply-To: <85690.rc412949134@nixpkgs.nixlore.dev>
References: <85690@nixpkgs.nixlore.dev> <85690.rc412949134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85690#discussion_r412960855
X-GitHub-Login: notpeelz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/v4l2sink.nix b/pkgs/applications/video/obs-studio/v4l2sink.nix
> @@ -1,42 +1,49 @@
> [...]
> +}:
>  
> -stdenv.mkDerivation {
> -  pname = "obs-v4l2sink-unstable";
> -  version = "20181012";
> +stdenv.mkDerivation rec {
> +  pname = "obs-v4l2sink";
> +  version = "0.1.0";

The changes on master are not very important. There's a couple localization fixes and only one build-related change (CatxFish/obs-v4l2sink@1ec3c8ada0e1040d867ce567f177be55cd278378), but it doesn't seem to be critical.

Personally I would rather stay on the release rev.
