From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tome2: init at 2.4
Date: Sun, 15 Sep 2019 14:11:12 +0000
Message-ID: <65438.rc324464819@nixpkgs.nixlore.dev>
In-Reply-To: <65438.patch.d3f6aef265a3@nixpkgs.nixlore.dev>
References: <65438@nixpkgs.nixlore.dev> <65438.patch.d3f6aef265a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65438#discussion_r324464819
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tome2/default.nix b/pkgs/games/tome2/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +let
> +  pname = "tome2";
> +  description = "A dungeon crawler similar to Angband, based on the works of Tolkien";
> +
> +  desktopItem = makeDesktopItem {
> +    desktopName = pname;
> +    name = pname;
> +    exec = "@out@/bin/${pname}-x11";

```
~/nixpkgs> cat /nix/store/vfmh86njwrm7xd3daili5r4knx163wcd-tome2-2.4/share/applications/tome2.desktop
[Desktop Entry]
Type=Application
Exec=@out@/bin/tome2-x11
Terminal=False
Name=tome2
Categories=Game;RolePlaying;
Icon=tome2
Comment=A dungeon crawler similar to Angband, based on the works of Tolkien
GenericName=tome2
```
