From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamemode: init at 1.4
Date: Wed, 07 Oct 2020 15:46:44 +0000
Message-ID: <67779.rc501119516@nixpkgs.nixlore.dev>
In-Reply-To: <67779.rc419645374@nixpkgs.nixlore.dev>
References: <67779@nixpkgs.nixlore.dev> <67779.rc419645374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67779#discussion_r501119516
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gamemode/default.nix b/pkgs/games/gamemode/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  mesonFlags = "-Dwith-systemd-user-unit-dir=share/systemd/user";
> +
> +  patches = [ ./gamemoderun.patch ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Optimise Linux system performance on demand";
> +    homepage = https://github.com/FeralInteractive/GameMode/;

Or simply use `src.meta.homepage` ;)
