From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Fri, 06 Aug 2021 07:25:01 +0000
Message-ID: <66415.rc684009049@nixpkgs.nixlore.dev>
In-Reply-To: <66415.patch.c5d61a5e93dc@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.patch.c5d61a5e93dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r684009049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/deliantra/deliantra-server.nix b/pkgs/games/deliantra/deliantra-server.nix
> @@ -0,0 +1,41 @@
> [...]
> +  nativeBuildInputs = [
> +    autoconf perl gperf optipng pngnq rsync imagemagick blitz
> +    pkg-config glib boost makeWrapper
> +  ];
> +  propagatedBuildInputs = perl-deps;
> +
> +  hardeningDisable = [ "format" ];
> +  patches = [ ./0001-abs.patch ./0002-datadir.patch ];

```suggestion
  patches = [
    ./0001-abs.patch
    ./0002-datadir.patch
  ];
```
