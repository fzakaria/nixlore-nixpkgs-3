From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lv: init at 4.51
Date: Mon, 02 Sep 2019 11:30:30 +0000
Message-ID: <66629.rc319919303@nixpkgs.nixlore.dev>
In-Reply-To: <66629.patch.2e68d1e54d58@nixpkgs.nixlore.dev>
References: <66629@nixpkgs.nixlore.dev> <66629.patch.2e68d1e54d58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66629#discussion_r319919303
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/lv/default.nix b/pkgs/tools/text/lv/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  version = "4.51";
> +
> +  src = fetchurl {
> +    url = "mirror://debian/pool/main/l/${pname}/${pname}_${version}.orig.tar.gz";
> +    sha256 = "0yf3idz1qspyff1if41xjpqqcaqa8q8icslqlnz0p9dj36gmm5l3";
> +  };
> +
> +  makeFlags = [ "prefix=$(out)" ];

You can use `prefix=${placeholder "out"}` here.
