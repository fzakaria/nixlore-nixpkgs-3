From: "rembo10" <rembo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headphones: init at 0.5.19
Date: Sun, 16 Sep 2018 19:34:34 +0000
Message-ID: <46514.rc217925224@nixpkgs.nixlore.dev>
In-Reply-To: <46514.rc217606027@nixpkgs.nixlore.dev>
References: <46514@nixpkgs.nixlore.dev> <46514.rc217606027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46514#discussion_r217925224
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/headphones/default.nix b/pkgs/servers/headphones/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ python2 ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -R {data,headphones,lib,Headphones.py} $out/
> +
> +    makeWrapper $out/Headphones.py $out/bin/headphones

No - that doesn't seem to work because it breaks the imports. Unless I'm doing something wrong? I just changed the makeWrapper line to `cp $out/Headphones.py $out/bin/headphones`
