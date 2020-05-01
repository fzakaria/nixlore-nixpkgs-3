From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-bad: fix compilation with opencv 4.3
Date: Fri, 01 May 2020 06:35:20 +0000
Message-ID: <86405.rc418435361@nixpkgs.nixlore.dev>
In-Reply-To: <86405.rc418434416@nixpkgs.nixlore.dev>
References: <86405@nixpkgs.nixlore.dev> <86405.rc418434416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86405#discussion_r418435361
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -104,6 +104,7 @@ in stdenv.mkDerivation rec {
>        sha256 = "0l1f6kqcl04q7w12a2b4qibcvjz6gqhs0csdv2wbvfd6zndpjm6p";
>      })
>      ./fix_pkgconfig_includedir.patch
> +    ./opencv-4.3.patch

I can do it like that, but then I will need to apply two patches:
https://gitlab.freedesktop.org/gstreamer/gst-plugins-bad/-/merge_requests/939
https://gitlab.freedesktop.org/gstreamer/gst-plugins-bad/-/merge_requests/1235

What do you think ?
