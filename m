From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tacacs+: init 4.0.4.28
Date: Sat, 31 Aug 2019 13:16:05 +0000
Message-ID: <64595.rc319723884@nixpkgs.nixlore.dev>
In-Reply-To: <64595.patch.b1bf3a811d6f@nixpkgs.nixlore.dev>
References: <64595@nixpkgs.nixlore.dev> <64595.patch.b1bf3a811d6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64595#discussion_r319723884
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tacacs+/default.nix b/pkgs/servers/tacacs+/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  };
> +
> +  buildInputs = [ tcp_wrappers flex bison perl ];
> +
> +  meta = with stdenv.lib; {
> +    description = "TACACS+ authentication daemon";
> +    homepage = "http://www.shrubbery.net/tac_plus/";
> +    license = [ "cisco" ];

If this license isn't included in `licenses.` maybe you should add it.
