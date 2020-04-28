From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osu-lazer: init at 2020.714.0
Date: Tue, 28 Apr 2020 15:55:30 +0000
Message-ID: <85021.rc416729752@nixpkgs.nixlore.dev>
In-Reply-To: <85021.patch.11f986d3c812@nixpkgs.nixlore.dev>
References: <85021@nixpkgs.nixlore.dev> <85021.patch.11f986d3c812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85021#discussion_r416729752
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/osu-lazer/default.nix b/pkgs/games/osu-lazer/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    };
> +  });
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    mkdir home
> +    export HOME=$PWD/home

```suggestion
    export HOME=$(mktemp -d)
```
