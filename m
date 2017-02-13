From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepalived: 1.2.19 -> 1.3.2
Date: Mon, 13 Feb 2017 20:59:34 +0000
Message-ID: <22754.rc100896398@nixpkgs.nixlore.dev>
In-Reply-To: <22754.patch.4ebfc1933563@nixpkgs.nixlore.dev>
References: <22754@nixpkgs.nixlore.dev> <22754.patch.4ebfc1933563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22754#discussion_r100896398
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/keepalived/default.nix b/pkgs/tools/networking/keepalived/default.nix
> @@ -1,34 +1,20 @@
> [...]
> -    url = "http://keepalived.org/software/${name}.tar.gz";
> -    sha256 = "0lrq963pxhgh74qmxjyy5hvxdfpm4r50v4vsrp559n0w5irsxyrj";
> +    url = "https://github.com/acassen/keepalived/archive/v${version}.tar.gz";
> +    sha256 = "0rsk21mwy07aas43xkmjbnxi8dknxvh8rcp3kb1s92w49jzxk40p";
>    };
>  
> -  buildInputs = [ openssl net_snmp libnl ];
> +  buildInputs = [ openssl ];

Does passing pkgconfig here, allow removal of the preConfigure export of PKG_CONFIG?
