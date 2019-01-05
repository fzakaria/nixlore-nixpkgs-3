From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-qt: wrap in separate derivation
Date: Sat, 05 Jan 2019 22:05:58 +0000
Message-ID: <53447.rc245489963@nixpkgs.nixlore.dev>
In-Reply-To: <53447.rc245485900@nixpkgs.nixlore.dev>
References: <53447@nixpkgs.nixlore.dev> <53447.rc245485900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53447#discussion_r245489963
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/qt.nix b/pkgs/applications/editors/neovim/qt.nix
> @@ -1,62 +1,74 @@
> [...]
> +
> +    enableParallelBuilding = true;
> +
> +    preCheck = ''
> +      # The GUI tests don't work, retry when
> +      # https://github.com/NixOS/nixpkgs/pull/44047 is resolved.
> +      sed -i ../test/CMakeLists.txt \
> +        -e '/^add_xtest_gui/d'

I tried that, it didn't fix the issue:

```
4/7 Test #7: tst_shell ........................***Failed    0.09 sec
QStandardPaths: XDG_RUNTIME_DIR not set, defaulting to '/build/runtime-nixbld'
qt.qpa.screen: QXcbConnection: Could not connect to display 
Could not connect to any X display.
```
