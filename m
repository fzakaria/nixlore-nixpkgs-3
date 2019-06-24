From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazygit: 0.7.2 -> 0.8
Date: Mon, 24 Jun 2019 13:12:54 +0000
Message-ID: <63694.rc296714399@nixpkgs.nixlore.dev>
In-Reply-To: <63694.rc296540097@nixpkgs.nixlore.dev>
References: <63694@nixpkgs.nixlore.dev> <63694.rc296540097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63694#discussion_r296714399
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/lazygit/default.nix b/pkgs/development/tools/lazygit/default.nix
> @@ -1,27 +1,24 @@
> [...]
> -
>    meta = with stdenv.lib; {
> -    inherit (src.meta) homepage;
>      description = "Simple terminal UI for git commands";
> +    homepage = "https://github.com/jesseduffield/lazygit";
>      license = licenses.mit;
> -    maintainers = with stdenv.lib.maintainers; [ fpletz ];
> -    platforms = stdenv.lib.platforms.unix;

Seems to also work on windows, since is has [releases for it](https://github.com/jesseduffield/lazygit/releases/tag/v0.8.1); and [`buildGoPackage` defaults this to `plataform.all`](https://github.com/nixos/nixpkgs/blob/0d1707c83468ba6b07d802e5ed097c1789585950/pkgs/development/go-packages/generic/default.nix#L235)
