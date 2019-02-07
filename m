From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mutt: 1.11.2 -> 1.11.4
Date: Thu, 07 Feb 2019 19:30:53 +0000
Message-ID: <55243.rc254835740@nixpkgs.nixlore.dev>
In-Reply-To: <55243.rc254647039@nixpkgs.nixlore.dev>
References: <55243@nixpkgs.nixlore.dev> <55243.rc254647039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55243#discussion_r254835740
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mutt/default.nix b/pkgs/applications/networking/mailreaders/mutt/default.nix
> @@ -27,15 +27,15 @@ with stdenv.lib;
> [...]
>      url = "http://ftp.mutt.org/pub/mutt/${name}.tar.gz";
> -    sha256 = "08w7lbhj5ba2zkjcd0cxkgfiy9y82yhg731xjg9i9292kz1x8p6s";
> +    sha256 = "0h8rmcc62n1pagm7mjjccd5fxyhhi4vbvp8m88digkdf5z0g8hm5";
>    };
>  
>    patches = optional smimeSupport (fetchpatch {
> -    url = "https://salsa.debian.org/mutt-team/mutt/raw/debian/1.11.2-2/debian/patches/misc/smime.rc.patch";
> +    url = "https://salsa.debian.org/mutt-team/mutt/raw/debian/1.11.3-2/debian/patches/misc/smime.rc.patch";

I actually changed the URL in 991d4bf68c7242dfb94f6d276c23749afc8c956d and stated in the commit message that we should use this patch as long as it's applyable.

@ryantm is it possible to avoid breaking such URLs during auto-updates? This got probably broken by f00dcf7f768573bc95e7119c99ff2f9c16fee4d5 and/or 09dae062b6eaefd5691d6eb6b2a096131e5400d0.
