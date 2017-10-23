From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awesomebump: 4.0 -> 5.1
Date: Mon, 23 Oct 2017 16:11:39 +0000
Message-ID: <30728.rc146317596@nixpkgs.nixlore.dev>
In-Reply-To: <30728.patch.f6f0b7ac5d10@nixpkgs.nixlore.dev>
References: <30728@nixpkgs.nixlore.dev> <30728.patch.f6f0b7ac5d10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30728#discussion_r146317596
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/awesomebump/default.nix b/pkgs/applications/graphics/awesomebump/default.nix
> @@ -1,26 +1,37 @@
> [...]
> -  enableParallelBuilding = true;
> +  buildInputs = [ qtbase qtscript qtdeclarative flex bison unzip ];
> +
> +  nativeBuildInputs = [ qmake makeWrapper ];
> +
> +  buildPhase = ''
> +    cd Sources/utils/QtnProperty
> +    unzip "${fetchurl { url = "https://github.com/kmkolasinski/QtnProperty/archive/master.zip"; sha256 = "1hd2bqxhv2w26b5xs5hwxc0s8q8z0bvlkz9zpnr814v8kwkqwp21";  } }"

Surely `master` can change?
