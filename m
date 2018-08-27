From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] incron: init at 0.5.12
Date: Mon, 27 Aug 2018 21:02:03 +0000
Message-ID: <45638.rc213114276@nixpkgs.nixlore.dev>
In-Reply-To: <45638.rc213102024@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev> <45638.rc213102024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638#discussion_r213114276
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/incron/default.nix b/pkgs/tools/system/incron/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    url = "https://github.com/ar-/incron/archive/0.5.12.tar.gz";
> +    sha256 = "14cgsfyl43pd86wy40m1xwr7ww023n2jyks66ngybz5s4gbhps6c";
> +  };
> +
> +  patches = [ ./default_path.patch ];
> +
> +  prePatch = ''
> +    sed -i "s|PREFIX = /usr/local|PREFIX = $out|g" Makefile

I'm not sure what the issue is then... I pasted your suggested makeFlags in but get this error:

install -m 0755 -d /usr/local/share/man/man1
install: cannot create directory '/usr': Permission denied

It appears to me in this case the value is not being overridden.
