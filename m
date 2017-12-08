From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to cross compile pkgs.gcc
Date: Fri, 08 Dec 2017 22:19:10 +0000
Message-ID: <25212.c350386411@nixpkgs.nixlore.dev>
In-Reply-To: <25212@nixpkgs.nixlore.dev>
References: <25212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25212#issuecomment-350386411
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fill in some further details on the failure mentioned above. The failing derivation is `/nix/store/2i6zfkwgfp601rmrvxrgda1bnaw1jwnf-acl-2.2.52-armv7l-unknown-linux-gnueabihf.drv`. `configure` is invoked with ` --build=x86_64-unknown-linux-gnu --host=armv7l-unknown-linux-gnueabihf` as expected. However, the environment tells a different story,
```
declare -x BUILD_AR="armv7l-unknown-linux-gnueabihf-ar"
declare -x BUILD_AS="armv7l-unknown-linux-gnueabihf-as"
declare -x BUILD_CC="armv7l-unknown-linux-gnueabihf-gcc"
declare -x NIX_BUILD_CC="/nix/store/jmsx7j3d9p08v0i5rrrx0clh0mglrn3w-armv7l-unknown-linux-gnueabihf-gcc-cross-wrapper-6.4.0-armv7l-unknown-linux-gnueabihf-stage-final"
declare -x nativeBuildInputs="/nix/store/gnlarkmq2kfmmw6y4qadbmph0m446alp-gettext-0.19.8-armv7l-unknown-linux-gnueabihf"
declare -x propagatedBuildInputs="/nix/store/s1njv9ykr485dsmsxm86k24yf5gwlrdj-attr-2.4.47-armv7l-unknown-linux-gnueabihf-dev"
declare -x propagatedNativeBuildInputs=""
```
