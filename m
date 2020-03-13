From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mmh: init at 0.4
Date: Fri, 13 Mar 2020 11:39:11 +0000
Message-ID: <75312.rc392177381@nixpkgs.nixlore.dev>
In-Reply-To: <75312.patch.b1c71ebe2b6a@nixpkgs.nixlore.dev>
References: <75312@nixpkgs.nixlore.dev> <75312.patch.b1c71ebe2b6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75312#discussion_r392177381
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mmh/default.nix b/pkgs/applications/networking/mailreaders/mmh/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  buildInputs = [ ncurses autoconf automake flex ];
> +  rev = "431604647f89d5aac7b199a7883e98e56e4ccf9e";
> +  src = fetchurl {
> +    url = "http://git.marmaro.de/?p=mmh;a=snapshot;h=${rev};sf=tgz";
> +    name = "mmh-${rev}.tgz";
> +    sha256 = "1q97p4g3f1q2m567i2dbx7mm7ixw3g91ww2rymwj42cxk9iyizhv";
> +  };
> +  preConfigure = "./autogen.sh";

Continuing from @veprbl's comment, then you'll probably won't need this as `autoreconfHook` takes care of running this.
