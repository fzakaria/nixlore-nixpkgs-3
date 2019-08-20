From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxqt: use qt5's mkDerivation
Date: Tue, 20 Aug 2019 03:33:25 +0000
Message-ID: <65482.c522838837@nixpkgs.nixlore.dev>
In-Reply-To: <65482@nixpkgs.nixlore.dev>
References: <65482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65482#issuecomment-522838837
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it does appear that the script for the environmental initialzation has an issue
```
if [ -z "$XDG_CONFIG_DIRS" ]; then
    export XDG_CONFIG_DIRS="/etc:/nix/store/hypj40wbcl8i9rl2b1915m4ny2yq28kg-lxqt-build-tools-0.6.0/etc/xdg:/var/empty/share"
else
    if ! contains "$XDG_CONFIG_DIRS" '/nix/store/hypj40wbcl8i9rl2b1915m4ny2yq28kg-lxqt-build-tools-0.6.0/etc/xdg'; then
        XDG_CONFIG_DIRS="$XDG_CONFIG_DIRS:/nix/store/hypj40wbcl8i9rl2b1915m4ny2yq28kg-lxqt-build-tools-0.6.0/etc/xdg"
    fi
fi
```

The nix store paths to `lxqt-build-tools` should be from within `lxqt-session`. Probably need to fix the cmake files.
As for where the it gets its settings, I'm pretty sure it's within `lxqt-session` and resolves it through the standard directories that could have gotten scrambled.
