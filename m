From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] gcc: put target-specific libs in lib output
Date: Sat, 20 Apr 2019 07:42:07 +0000
Message-ID: <58606.c485067171@nixpkgs.nixlore.dev>
In-Reply-To: <58606@nixpkgs.nixlore.dev>
References: <58606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58606#issuecomment-485067171
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have confirmed that removing these lines https://github.com/NixOS/nixpkgs/blob/6e13c77169ca5116b2817799afde24be44e396e5/pkgs/development/compilers/gcc/builder.sh#L147-L150 results in my test case having the correct dependencies:
```
% nix-store -q --tree $(nix eval nixpkgs.pkgsCross.armv7l-hf-multiplatform.hello-cpp.outPath | tr -d '"')
/nix/store/fcq18z9pl303yihl0qsj8liqg4n1rm6b-hello-cpp-2-armv7l-unknown-linux-gnueabihf
+---/nix/store/2mm8gpnipz6i27s2314wm35kdih2kimm-glibc-2.27-armv7l-unknown-linux-gnueabihf
|   +---/nix/store/2mm8gpnipz6i27s2314wm35kdih2kimm-glibc-2.27-armv7l-unknown-linux-gnueabihf [...]
+---/nix/store/28nb6zzh6mjj3706s0w4jyvvh5hb4dnb-armv7l-unknown-linux-gnueabihf-stage-final-gcc-7.4.0-lib
    +---/nix/store/2mm8gpnipz6i27s2314wm35kdih2kimm-glibc-2.27-armv7l-unknown-linux-gnueabihf [...]
    +---/nix/store/28nb6zzh6mjj3706s0w4jyvvh5hb4dnb-armv7l-unknown-linux-gnueabihf-stage-final-gcc-7.4.0-lib [...]
```
