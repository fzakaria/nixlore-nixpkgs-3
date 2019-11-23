From: "gamb" <gamb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bs-platform: init at 6.2.1
Date: Sat, 23 Nov 2019 17:38:40 +0000
Message-ID: <73570.rc349881844@nixpkgs.nixlore.dev>
In-Reply-To: <73570.patch.542f4c577038@nixpkgs.nixlore.dev>
References: <73570@nixpkgs.nixlore.dev> <73570.patch.542f4c577038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73570#discussion_r349881844
X-GitHub-Login: gamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bs-platform/bs-platform-62.nix b/pkgs/development/compilers/bs-platform/bs-platform-62.nix
> @@ -0,0 +1,52 @@
> [...]
> +    done
> +
> +    rm -f $out/vendor/ninja/snapshot/ninja.linux
> +    cp ${ninja}/bin/ninja $out/vendor/ninja/snapshot/ninja.linux
> +    node $out/scripts/ninja.js config
> +    node $out/scripts/ninja.js build
> +
> +    sed -i 's:./configure.py --bootstrap:python3.5 ./configure.py --bootstrap:' $out/scripts/install.js

Might be preferential to do this within the patch phase
