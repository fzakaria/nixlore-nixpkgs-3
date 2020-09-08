From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.autoload: init
Date: Tue, 08 Sep 2020 19:10:23 +0000
Message-ID: <87981.rc485138108@nixpkgs.nixlore.dev>
In-Reply-To: <87981.patch.59e1c160302c@nixpkgs.nixlore.dev>
References: <87981@nixpkgs.nixlore.dev> <87981.patch.59e1c160302c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87981#discussion_r485138108
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/autoload.nix b/pkgs/applications/video/mpv/scripts/autoload.nix
> @@ -0,0 +1,35 @@
> [...]
> +    url = "https://raw.githubusercontent.com/mpv-player/mpv/e162bcb5a09b5ad514636684314e8e797ab2a47b/TOOLS/lua/autoload.lua";
> +    sha256 = "0fs04dzz7zcprprsmhnwzn6ma6x6v3jkyx8yyf0rdcna51ndrxbk";
> +  };
> +  dontBuild = true;
> +  dontUnpack = true;
> +  installPhase = ''
> +    mkdir -p $out/share/mpv/scripts
> +    cp ${src} $out/share/mpv/scripts/autoload.lua

```suggestion
    install -Dm644 ${src} $out/share/mpv/scripts/autoload.lua
```
