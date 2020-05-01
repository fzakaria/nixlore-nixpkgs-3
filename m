From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-bad: fix compilation with opencv 4.3
Date: Fri, 01 May 2020 06:30:16 +0000
Message-ID: <86405.rc418434416@nixpkgs.nixlore.dev>
In-Reply-To: <86405.patch.e7d3d3b51f0a@nixpkgs.nixlore.dev>
References: <86405@nixpkgs.nixlore.dev> <86405.patch.e7d3d3b51f0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86405#discussion_r418434416
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -104,6 +104,7 @@ in stdenv.mkDerivation rec {
>        sha256 = "0l1f6kqcl04q7w12a2b4qibcvjz6gqhs0csdv2wbvfd6zndpjm6p";
>      })
>      ./fix_pkgconfig_includedir.patch
> +    ./opencv-4.3.patch

```
(fetchpatch {
  url = "https://gitlab.freedesktop.org/gstreamer/gst-plugins-bad/-/commit/93af23258922d60b7281c380da3db99e358a5711.patch";
  sha256 = "<REPLACE_ME>";
})
```
