From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome3: always use latest vala
Date: Thu, 10 Oct 2019 16:11:58 +0000
Message-ID: <70891.rc333610931@nixpkgs.nixlore.dev>
In-Reply-To: <70891.patch.1d906f0b5610@nixpkgs.nixlore.dev>
References: <70891@nixpkgs.nixlore.dev> <70891.patch.1d906f0b5610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70891#discussion_r333610931
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/default.nix b/pkgs/desktops/gnome-3/default.nix
> @@ -358,4 +357,6 @@ lib.makeScope pkgs.newScope (self: with self; {
>    gamesPackages = throw "deprecated 2019-08-25: please use `services.gnome3.games.enable`";
>  
>    nautilus-sendto = throw "deprecated 2019-09-17: abandoned";
> +
> +  vala = pkgs.vala; # added 2019-10-10

```suggestion
  inherit (pkgs) vala; # added 2019-10-10
```
