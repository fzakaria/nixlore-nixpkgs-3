From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use ccache with clang on Linux
Date: Thu, 25 May 2023 10:27:27 +0000
Message-ID: <49894.c1562664172@nixpkgs.nixlore.dev>
In-Reply-To: <49894@nixpkgs.nixlore.dev>
References: <49894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49894#issuecomment-1562664172
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ccache now supports a flag to ignore the random-seed, this works for me:
```nix
    # See https://nixos.wiki/wiki/CCache on how to enable ccache on the system
    ccacheStdenv = pkgs.ccacheStdenv.override {
      inherit (pkgs.llvmPackages_latest) stdenv;

      # Flags to debug ccache
      # export CCACHE_DEBUG=1
      # export CCACHE_DEBUGDIR="/var/cache/ccache/log"
      extraConfig = ''
        export CCACHE_DIR="/var/cache/ccache"
        # Ignore -frandom-seed: https://github.com/NixOS/nixpkgs/issues/109033
        export CCACHE_SLOPPINESS=random_seed
        export CCACHE_UMASK=007
        if [ ! -d "$CCACHE_DIR" ]; then
          echo "====="
          echo "Directory '$CCACHE_DIR' does not exist"
          echo "Please create it with:"
          echo "  sudo mkdir -m0770 '$CCACHE_DIR'"
          echo "  sudo chown root:nixbld '$CCACHE_DIR'"
          echo "====="
          exit 1
        fi
        if [ ! -w "$CCACHE_DIR" ]; then
          echo "====="
          echo "Directory '$CCACHE_DIR' is not accessible for user $(whoami)"
          echo "Please verify its access permissions"
          echo "====="
          exit 1
        fi
      '';
    };

    # Use as ccacheStdenv.mkDerivation { … }
```
