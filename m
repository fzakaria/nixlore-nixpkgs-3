From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tacacs+: init 4.0.4.28
Date: Sat, 31 Aug 2019 21:58:03 +0000
Message-ID: <64595.rc319737348@nixpkgs.nixlore.dev>
In-Reply-To: <64595.rc319723925@nixpkgs.nixlore.dev>
References: <64595@nixpkgs.nixlore.dev> <64595.rc319723925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64595#discussion_r319737348
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tacacs+/default.nix b/pkgs/servers/tacacs+/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    url = "ftp://ftp.shrubbery.net/pub/tac_plus/tacacs-F${version}.tar.gz";
> +    sha256 = "17i18z3s58c8yy8jxp01q3hzz5nirs4cjxms18zzkli6ip4jszql";
> +  };
> +
> +  buildInputs = [ tcp_wrappers flex bison perl ];
> +
> +  meta = with stdenv.lib; {
> +    description = "TACACS+ authentication daemon";

@0x4A6F specifically:
> For brevity, don’t repeat the name of package — just describe what it does.
