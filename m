From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Updates gstreamer and plugins to 1.14.0
Date: Sun, 01 Apr 2018 13:36:55 +0000
Message-ID: <38149.rc178458371@nixpkgs.nixlore.dev>
In-Reply-To: <38149.rc178447075@nixpkgs.nixlore.dev>
References: <38149@nixpkgs.nixlore.dev> <38149.rc178447075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38149#discussion_r178458371
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -42,18 +43,27 @@ stdenv.mkDerivation rec {
> [...]
> -    sha256 = "1v5z3i5ha20gmbb3r9dwsaaspv5fm1jfzlzwlzqx1gjj31v5kl1n";
> +    sha256 = "17sgzgx1c54k5rzz7ljyz3is0n7yj56k74vv05h8z1gjnsnjnppd";
>    };
>  
>    outputs = [ "out" "dev" ];
>  
> -  nativeBuildInputs = [ pkgconfig python ];
> +  nativeBuildInputs = [ meson ninja pkgconfig python ];

Why isn't `gettext` and `ninja` automatically propagated by meson? But I will add it.
