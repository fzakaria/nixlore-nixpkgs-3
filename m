From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferm: 2.4.1 -> 2.5
Date: Mon, 02 Dec 2019 21:56:56 +0000
Message-ID: <74841.rc352880136@nixpkgs.nixlore.dev>
In-Reply-To: <74841.patch.0cf301d95f38@nixpkgs.nixlore.dev>
References: <74841@nixpkgs.nixlore.dev> <74841.patch.0cf301d95f38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74841#discussion_r352880136
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ferm/default.nix b/pkgs/tools/networking/ferm/default.nix
> @@ -1,12 +1,14 @@
> [...]
>    src = fetchurl {
> -    url = "http://ferm.foo-projects.org/download/2.4/ferm-${version}.tar.xz";
> -    sha256 = "1fv8wk513yysp4q0i65rl2m0hg2lxwwgk9ppprsca1xcxrdpsvwa";
> +    url = "http://ferm.foo-projects.org/download/${majorMinor version}/ferm-${version}.tar.xz";
> +    sha256 = "0lxqcpirphihpvdqrh5kq0621aqq0h2vdy9q2v85gqdhd52js20p";
>    };
>  
>    buildInputs = [ perl ipset ebtables iptables makeWrapper ];

(nitpick but) makeWrapper should be in `nativeBuildInputs`
