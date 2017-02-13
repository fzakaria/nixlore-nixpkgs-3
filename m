From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epic5: init at 2.0.1
Date: Mon, 13 Feb 2017 21:46:00 +0000
Message-ID: <22730.rc100906519@nixpkgs.nixlore.dev>
In-Reply-To: <22730.patch.66eba1f3e0f0@nixpkgs.nixlore.dev>
References: <22730@nixpkgs.nixlore.dev> <22730.patch.66eba1f3e0f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22730#discussion_r100906519
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/epic5/default.nix b/pkgs/applications/networking/irc/epic5/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    url = "http://ftp.epicsol.org/pub/epic/EPIC5-PRODUCTION/${name}.tar.xz";
> +    sha256 = "1ap73d5f4vccxjaaq249zh981z85106vvqmxfm4plvy76b40y9jm";
> +    };
> +
> +   # Darwin needs libiconv, tcl; while Linux build don't
> + 
> +   buildInputs = [ openssl ncurses ]  
> +   ++ stdenv.lib.optional

While it works, it's preferred not to have nested lists in buildInputs. You can use `stdenv.lib.optionals` to add a list of conditional inputs.
