From: "herrwiese" <herrwiese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sogo: init at 4.3.2
Date: Thu, 16 Apr 2020 22:00:59 +0000
Message-ID: <79175.rc409873934@nixpkgs.nixlore.dev>
In-Reply-To: <79175.patch.d68171e32759@nixpkgs.nixlore.dev>
References: <79175@nixpkgs.nixlore.dev> <79175.patch.d68171e32759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79175#discussion_r409873934
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sope/default.nix b/pkgs/development/libraries/sope/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  configureFlags = [ "--prefix=" "--disable-debug" "--enable-xml" "--with-ssl=ssl" "--enable-mysql" "--enable-openldap" ]
> +    ++ optional (postgresql != null) "--enable-postgresql";
> +
> +  # Yes, this is ugly.
> +  preFixup = ''
> +    cp -rlPa $out/nix/store/*/* $out
> +    rm -rf $out/nix/store

This should be `rm -rf $out/nix`, otherwise it leaves an empty `nix` dir behind.
