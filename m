From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcrackzip: init at 1.0
Date: Fri, 16 Dec 2016 11:06:00 +0000
Message-ID: <21095.rc92793441@nixpkgs.nixlore.dev>
In-Reply-To: <21095.rc92787045@nixpkgs.nixlore.dev>
References: <21095@nixpkgs.nixlore.dev> <21095.rc92787045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21095#discussion_r92793441
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fcrackzip/default.nix b/pkgs/tools/security/fcrackzip/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  name = "fcrackzip-${version}";
> +  version = "1.0";
> +  src = fetchurl {
> +    url = "http://oldhome.schmorp.de/marc/data/${name}.tar.gz";
> +    sha256 = "0l1qsk949vnz18k4vjf3ppq8p497966x4c7f2yx18x8pk35whn2a";
> +  };
> +
> +  patches = [ ./fcrackzip_forkexec.patch ];

I had to modify it a bit because it was a patch over a patched file
