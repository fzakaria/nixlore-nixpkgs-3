From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tome2: init at 2.4
Date: Sat, 31 Aug 2019 12:10:11 +0000
Message-ID: <65438.rc319722012@nixpkgs.nixlore.dev>
In-Reply-To: <65438.patch.d3f6aef265a3@nixpkgs.nixlore.dev>
References: <65438@nixpkgs.nixlore.dev> <65438.patch.d3f6aef265a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65438#discussion_r319722012
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tome2/default.nix b/pkgs/games/tome2/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "tome2";
> +  description = "A dungeon crawler similar to Angband, based on the works of Tolkien.";
> +
> +  desktop = makeDesktopItem {
> +    desktopName = pname;
> +    name = pname;
> +    exec = "@out@/bin/${pname}-x11";
> +    icon = "${pname}";

-> `icon = pname;`
