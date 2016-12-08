From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make cross-compiling with the crossSystem argument work
Date: Thu, 08 Dec 2016 11:52:59 +0000
Message-ID: <18386.c265722915@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386#issuecomment-265722915
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `pkgs/development/compilers/gcc/5/default.nix`:

````
130     crossConfigureFlags = let
131         gccArch = stdenv.cross.gcc.arch or null;
132         gccCpu = stdenv.cross.gcc.cpu or null;
133         gccAbi = stdenv.cross.gcc.abi or null;
134         gccFpu = stdenv.cross.gcc.fpu or null;
135         gccFloat = stdenv.cross.gcc.float or null;
136         gccMode = stdenv.cross.gcc.mode or null;
137         withArch = if gccArch != null then " --with-arch=${gccArch}" else "";
138         withCpu = if gccCpu != null then " --with-cpu=${gccCpu}" else "";
139         withAbi = if gccAbi != null then " --with-abi=${gccAbi}" else "";
140         withFpu = if gccFpu != null then " --with-fpu=${gccFpu}" else "";
141         withFloat = if gccFloat != null then " --with-float=${gccFloat}" else "";
142         withMode = if gccMode != null then " --with-mode=${gccMode}" else "";
143       in
144         "--target=${cross.config}" +
145         withArch +
146         withCpu +
147         withAbi +
148         withFpu +
149         withFloat +
150         withMode +
````

After your changes `stdenv.cross` is `null` here (in the case of `gcc-5.4.0-armv6l-unknown-linux-gnueabi-stage-final.drv`) so all the `withFoo` flags are empty. The `cross` variable seems to contain the correct things though. So that needs either `s/stdenv.cross/cross/` or figuring out why `stdenv.cross` is not set if the difference was unintentional.
