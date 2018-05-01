From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: init at 0.2.0
Date: Tue, 01 May 2018 08:23:52 +0000
Message-ID: <39748.rc185184329@nixpkgs.nixlore.dev>
In-Reply-To: <39748.patch.6dbc010a7dfa@nixpkgs.nixlore.dev>
References: <39748@nixpkgs.nixlore.dev> <39748.patch.6dbc010a7dfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39748#discussion_r185184329
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bat/default.nix b/pkgs/tools/misc/bat/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  buildInputs = with pkgs; [ openssl pkgconfig cmake zlib file perl curl ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A cat(1) clone with syntax highlighting and Git integration";
> +    homepage    = https://github.com/sharkdp/bat;
> +    license     = licenses.mit;
> +    maintainers = [];
> +    platforms   = platforms.unix;

Please fix the build for Darwin or exclude it here.
