From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] incron: init at 0.5.12
Date: Mon, 27 Aug 2018 20:55:32 +0000
Message-ID: <45638.rc213112402@nixpkgs.nixlore.dev>
In-Reply-To: <45638.rc213102024@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev> <45638.rc213102024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638#discussion_r213112402
X-GitHub-Login: jtojnar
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

Ok, found it: https://www.gnu.org/software/make/manual/html_node/Overriding.html#Overriding `makeFlags` really have greater priority.
