From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] postfix/dovecot/nginx/bird: fix cross build
Date: Tue, 11 Dec 2018 01:05:58 +0000
Message-ID: <51848.rc240440887@nixpkgs.nixlore.dev>
In-Reply-To: <51848.patch.40bd2d4157d5@nixpkgs.nixlore.dev>
References: <51848@nixpkgs.nixlore.dev> <51848.patch.40bd2d4157d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51848#discussion_r240440887
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
> @@ -60,8 +60,25 @@ stdenv.mkDerivation {
> [...]
> +      url = "https://raw.githubusercontent.com/openwrt/packages/master/net/nginx/patches/101-feature_test_fix.patch";
> +      sha256 = "0v6890a85aqmw60pgj3mm7g8nkaphgq65dj4v9c6h58wdsrc6f0y";
> +    })
> +    (fetchpatch {
> +      url = "https://raw.githubusercontent.com/openwrt/packages/master/net/nginx/patches/103-sys_nerr.patch";
> +      sha256 = "0s497x6mkz947aw29wdy073k8dyjq8j99lax1a1mzpikzr4rxlmd";
> +    })
> +  ];

@fpletz @thoughtpolice do you find these patches acceptable w.r.t. cross-compiling or do you prefer excluding nginx here?
