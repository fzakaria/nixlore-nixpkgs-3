From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] incron: init at 0.5.12
Date: Tue, 28 Aug 2018 23:05:00 +0000
Message-ID: <45638.rc213500038@nixpkgs.nixlore.dev>
In-Reply-To: <45638.patch.d7d7533c1853@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev> <45638.patch.d7d7533c1853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638#discussion_r213500038
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/incron/default.nix b/pkgs/tools/system/incron/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  installTargets = [ "install-man" ];
> +
> +  preInstall = ''
> +    mkdir -p $out/bin
> +
> +    # make install doesn't work because setuid and permissions
> +    # just manually install the binaries instead
> +    cp incrond incrontab $out/bin/

Use of `install` for `mkdir -p` and `cp` here might be slightly better, but this is a minor nit and should work as is.
