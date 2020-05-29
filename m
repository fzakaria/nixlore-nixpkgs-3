From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex: init at unstable-2020-06-19
Date: Fri, 29 May 2020 23:31:21 +0000
Message-ID: <88821.rc432781652@nixpkgs.nixlore.dev>
In-Reply-To: <88821.rc432504244@nixpkgs.nixlore.dev>
References: <88821@nixpkgs.nixlore.dev> <88821.rc432504244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88821#discussion_r432781652
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sm64pc/default.nix b/pkgs/games/sm64pc/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ python3 pkg-config ];
> +  buildInputs = [ audiofile SDL2 hexdump ];
> +
> +  inherit baseRom;
> +
> +  makeFlags = [ "VERSION=${region}" ] ++ compileFlags;

I prefer using the better camera, but it probably shouldn't be enabled by default. The `BETTERCAMERA` flag can be set with the `compileFlags` argument.

```nix
sm64pc.override { compileFlags = [ "BETTERCAMERA=1" ]; }
```
