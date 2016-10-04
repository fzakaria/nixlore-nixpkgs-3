From: "KibaFox" <KibaFox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyfugue: init at 50b8
Date: Tue, 04 Oct 2016 21:49:54 +0000
Message-ID: <19224.rc81861799@nixpkgs.nixlore.dev>
In-Reply-To: <19224.rc81847223@nixpkgs.nixlore.dev>
References: <19224@nixpkgs.nixlore.dev> <19224.rc81847223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19224#discussion_r81861799
X-GitHub-Login: KibaFox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tinyfugue/default.nix b/pkgs/games/tinyfugue/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  configureFlags = optional (!sslSupport) "--disable-ssl";
> +
> +  buildInputs =
> +    [ ncurses zlib ]
> +    ++ optional sslSupport openssl;
> +
> +  meta = {

@joachifm I've added the `license` attribute on line 33.
