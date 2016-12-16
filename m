From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcrackzip: init at 1.0
Date: Fri, 16 Dec 2016 10:24:51 +0000
Message-ID: <21095.rc92786892@nixpkgs.nixlore.dev>
In-Reply-To: <21095.patch.efea905e0d4a@nixpkgs.nixlore.dev>
References: <21095@nixpkgs.nixlore.dev> <21095.patch.efea905e0d4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21095#discussion_r92786892
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fcrackzip/default.nix b/pkgs/tools/security/fcrackzip/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    url = "http://oldhome.schmorp.de/marc/data/${name}.tar.gz";
> +    sha256 = "0l1qsk949vnz18k4vjf3ppq8p497966x4c7f2yx18x8pk35whn2a";
> +  };
> +
> +  patches = [ ./fcrackzip_forkexec.patch ];
> +
> +  buildInputs = [ ];
> +#  installFlags = "PREFIX=\${out}";

Please remove this line if it's not needed.
