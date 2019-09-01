From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtmpdump: use OpenSSL 1.1 to fix gstreamer crash
Date: Sun, 01 Sep 2019 03:03:23 +0000
Message-ID: <67842.rc319742158@nixpkgs.nixlore.dev>
In-Reply-To: <67842.patch.38cac86769ab@nixpkgs.nixlore.dev>
References: <67842@nixpkgs.nixlore.dev> <67842.patch.38cac86769ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67842#discussion_r319742158
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/rtmpdump/default.nix b/pkgs/tools/video/rtmpdump/default.nix
> @@ -9,17 +9,25 @@ assert gnutlsSupport -> gnutlsSupport != null && nettle != null && !opensslSuppo
> [...]
> +    rev = "c5f04a58fc2aeea6296ca7c44ee4734c18401aa3";
> +    sha256 = "07ias612jgmxpam9h418kvlag32da914jsnjsfyafklpnh8gdzjb";
>    };
>  
> +  patches = [
> +    # Fix build with OpenSSL 1.1
> +    (fetchpatch {
> +      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/media-video/rtmpdump/files/rtmpdump-openssl-1.1.patch?id=1e7bef484f96e7647f5f0911d3c8caa48131c33b";

```suggestion
      name = "rtmpdump-openssl-1.1.patch";
      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/media-video/rtmpdump/files/rtmpdump-openssl-1.1.patch?id=1e7bef484f96e7647f5f0911d3c8caa48131c33b";
```
