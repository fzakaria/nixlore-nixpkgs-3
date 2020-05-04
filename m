From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamemode: init at 1.4
Date: Mon, 04 May 2020 18:37:56 +0000
Message-ID: <67779.rc419645209@nixpkgs.nixlore.dev>
In-Reply-To: <67779.patch.5c92aa620096@nixpkgs.nixlore.dev>
References: <67779@nixpkgs.nixlore.dev> <67779.patch.5c92aa620096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67779#discussion_r419645209
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gamemode/default.nix b/pkgs/games/gamemode/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  nativeBuildInputs = [ meson ninja pkgconfig ];
> +
> +  buildInputs = [ systemd dbus ];
> +
> +  src = fetchFromGitHub {
> +    owner = "FeralInteractive";
> +    repo = "gamemode";
> +    rev = "7ced21f4b30cc4ceb67928889bc57af8784f1009";

```suggestion
    rev = version;
```
