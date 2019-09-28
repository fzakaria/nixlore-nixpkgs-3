From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnomeExtensions.drop-down-terminal: init at v24
Date: Sat, 28 Sep 2019 20:46:39 +0000
Message-ID: <69834.rc329326369@nixpkgs.nixlore.dev>
In-Reply-To: <69834.patch.e4e57dc437b6@nixpkgs.nixlore.dev>
References: <69834@nixpkgs.nixlore.dev> <69834.patch.e4e57dc437b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69834#discussion_r329326369
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/drop-down-terminal/default.nix b/pkgs/desktops/gnome-3/extensions/drop-down-terminal/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  name = "gnome-shell-extension-drop-down-terminal-${version}";

```suggestion
  pname = "gnome-shell-extension-drop-down-terminal";
```

when attributes `pname` and `version` are present they're automatically used to make `name`
`name = "${pname}-${version}";`
