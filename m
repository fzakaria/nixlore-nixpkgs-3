From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] appimage-run: unify appimageTools and appimage-run
Date: Mon, 09 Mar 2020 11:13:27 +0000
Message-ID: <81833.rc389596099@nixpkgs.nixlore.dev>
In-Reply-To: <81833.patch.a3df64c8a7bd@nixpkgs.nixlore.dev>
References: <81833@nixpkgs.nixlore.dev> <81833.patch.a3df64c8a7bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81833#discussion_r389596099
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
> @@ -1,71 +1,39 @@
> [...]
> -        *) echo "Unsupported AppImage Type: $appimageType";;
> -      esac
> -    '';
> +  appimage-exec = pkgs.substituteAll {
> +    src = ./appimage-exec.sh;
> +    isExecutable = true;
> +    dir = "bin";
> +    path = with pkgs; lib.makeBinPath [ pv ripgrep file radare2 libarchive jq squashfsTools coreutils bash ];

```suggestion
    path = lib.makeBinPath [ pv ripgrep file radare2 libarchive jq squashfsTools coreutils bash ];
```
