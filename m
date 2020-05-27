From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg{_4,-full}: 4.2.2 -> 4.2.3, ffmpeg_2_8: 2.8.15 -> 2.8.16
Date: Wed, 27 May 2020 03:03:08 +0000
Message-ID: <88561.rc430831520@nixpkgs.nixlore.dev>
In-Reply-To: <88561.rc430828203@nixpkgs.nixlore.dev>
References: <88561@nixpkgs.nixlore.dev> <88561.rc430828203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88561#discussion_r430831520
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg-full/default.nix b/pkgs/development/libraries/ffmpeg-full/default.nix
> @@ -239,11 +239,11 @@ assert opensslExtlib -> gnutls == null && openssl != null && nonfreeLicensing;
> [...]
>    pname = "ffmpeg-full";
> -  version = "4.2.2";
> +  version = "4.2.3";
>  
>    src = fetchurl {
> -    url = "https://www.ffmpeg.org/releases/ffmpeg-${version}.tar.xz";
> -    sha256 = "176jn1lcdf0gk7sa5l2mv0faqp5dsqdhx1gqcrgymqhfmdal4xfb";
> +    url = "https://www.ffmpeg.org/releases/ffmpeg-${version}.tar.bz2";

Reusing the hash from `ffmpeg_4` which uses `bz2`.

Not sure why they were using different tarballs, `ffmpeg-full` was changed to `xz` in 3a61de4e69431c667e6b900364a4229cd12f7019.
