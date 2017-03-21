From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gargoyle: init at 2017-03-12
Date: Tue, 21 Mar 2017 21:24:00 +0000
Message-ID: <24032.rc107279265@nixpkgs.nixlore.dev>
In-Reply-To: <24032.rc106814495@nixpkgs.nixlore.dev>
References: <24032@nixpkgs.nixlore.dev> <24032.rc106814495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24032#discussion_r107279265
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gargoyle/default.nix b/pkgs/games/gargoyle/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  '';
> +
> +  buildPhase = "jam -j$NIX_BUILD_CORES";
> +
> +  installPhase = if stdenv.isDarwin then (builtins.readFile ./darwin.sh) else ''
> +    jam -j$NIX_BUILD_CORES install
> +    mkdir -p "$out/bin"
> +    ln -s ../libexec/gargoyle/gargoyle "$out/bin"

problem still persists:

```
$ find .
./etc
./etc/garglk.ini
./bin
./bin/gargoyle
./share
./share/icons
./share/icons/hicolor
./share/icons/hicolor/32x32
./share/icons/hicolor/32x32/apps
./share/icons/hicolor/32x32/apps/gargoyle-house.png
./share/applications
./share/applications/gargoyle.desktop
$ ls -la bin/gargoyle                                        
lrwxrwxrwx 1 root root 28 Jan  1  1970 bin/gargoyle -> ../libexec/gargoyle/gargoyle
```
