From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] llvmPackages_{38,39}: musl compat, minor cleanup
Date: Sat, 23 Jun 2018 20:32:05 +0000
Message-ID: <42452.rc197621923@nixpkgs.nixlore.dev>
In-Reply-To: <42452.rc197618119@nixpkgs.nixlore.dev>
References: <42452@nixpkgs.nixlore.dev> <42452.rc197618119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42452#discussion_r197621923
X-GitHub-Login: dtzWill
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

(since that PR will conflict with this one if not based on top, I'll wait to put that together until this is merged since I think there's little controversial/risky here, esp in comparison :))
