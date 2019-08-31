From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tacacs+: init 4.0.4.28
Date: Sat, 31 Aug 2019 13:17:28 +0000
Message-ID: <64595.rc319723925@nixpkgs.nixlore.dev>
In-Reply-To: <64595.patch.b1bf3a811d6f@nixpkgs.nixlore.dev>
References: <64595@nixpkgs.nixlore.dev> <64595.patch.b1bf3a811d6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64595#discussion_r319723925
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

https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
> A short (one-line) description of the package. This is shown by nix-env -q --description and also on the Nixpkgs release pages.
Don’t include a period at the end. Don’t include newline characters. Capitalise the first character. For brevity, don’t repeat the name of package — just describe what it does.
Wrong: "libpng is a library that allows you to decode PNG images."
Right: "A library for decoding PNG images"
