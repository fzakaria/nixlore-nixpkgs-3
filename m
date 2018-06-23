From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] llvmPackages_{38,39}: musl compat, minor cleanup
Date: Sat, 23 Jun 2018 17:57:47 +0000
Message-ID: <42452.rc197618826@nixpkgs.nixlore.dev>
In-Reply-To: <42452.rc197618119@nixpkgs.nixlore.dev>
References: <42452@nixpkgs.nixlore.dev> <42452.rc197618119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42452#discussion_r197618826
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/3.8/llvm.nix b/pkgs/development/compilers/llvm/3.8/llvm.nix
> @@ -81,6 +85,14 @@ in stdenv.mkDerivation rec {
>      ++ stdenv.lib.optionals ( isDarwin) [
>      "-DLLVM_ENABLE_LIBCXX=ON"
>      "-DCAN_TARGET_i386=false"
> +  ] ++ stdenv.lib.optionals stdenv.hostPlatform.isMusl [
> +    "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}"

I assume since the `nativeBuildInput` stuff is done in here, doing that too wouldn't make it a mass rebuild, right? I'd ping whoever asked before, either in this PR, or a 3rd master PR (not the 4 5 6 one).
