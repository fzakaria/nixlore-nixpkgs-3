From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallabag: init at 2.1.1
Date: Fri, 14 Oct 2016 14:20:01 +0000
Message-ID: <19528.rc83430945@nixpkgs.nixlore.dev>
In-Reply-To: <19528.rc83372568@nixpkgs.nixlore.dev>
References: <19528@nixpkgs.nixlore.dev> <19528.rc83372568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19528#discussion_r83430945
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wallabag/default.nix b/pkgs/servers/web-apps/wallabag/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  outputs = [ "out" "doc" ];
> +
> +  patchPhase = ''
> +    substituteInPlace app/AppKernel.php \
> +      --replace "__DIR__" "getenv('WALLABAG_DATA')"
> +    substituteInPlace var/bootstrap.php.cache \
> +      --replace "\$this->rootDir = \$this->getRootDir()" "\$this->rootDir = getenv('WALLABAG_DATA')"
> +  ''; # exposes $WALLABAG_DATA

I added it in `longDescription`.
