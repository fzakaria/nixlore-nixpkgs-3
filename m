From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_9: fix compilation of HIP-code
Date: Tue, 14 Jan 2020 18:09:27 +0000
Message-ID: <77476.rc366492289@nixpkgs.nixlore.dev>
In-Reply-To: <77476.patch.aef8741cbcc3@nixpkgs.nixlore.dev>
References: <77476@nixpkgs.nixlore.dev> <77476.patch.aef8741cbcc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77476#discussion_r366492289
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/9/clang/default.nix b/pkgs/development/compilers/llvm/9/clang/default.nix
> @@ -50,6 +50,13 @@ let
>               -e 's/Args.hasArg(options::OPT_nostdlibinc)/true/' \
>               lib/Driver/ToolChains/*.cpp
> 
> +      # Patch to force correct executable path for hip (llvm-link,opt,llc,lld)
> +      sed -i -e 's|SmallString<128> ExecPath(C.getDriver().Dir);|SmallString<128> ExecPath(C.getDriver().Name.find("clang") != std::string::npos ? "${llvm}/bin" : C.getDriver().Dir);|' \
> +             -e 's|SmallString<128> OptPath(C.getDriver().Dir);|SmallString<128> OptPath(C.getDriver().Name.find("clang") != std::string::npos ? "${llvm}/bin" : C.getDriver().Dir);|' \
> +             -e 's|SmallString<128> LlcPath(C.getDriver().Dir);|SmallString<128> LlcPath(C.getDriver().Name.find("clang") != std::string::npos ? "${llvm}/bin" : C.getDriver().Dir);|' \
> +             -e 's|SmallString<128> LldPath(C.getDriver().Dir);|SmallString<128> LldPath(C.getDriver().Name.find("clang") != std::string::npos ? "${bintools}/bin" : C.getDriver().Dir);|' \

binutils only has lld for clang toolchains. We should use the `lld` package here instead.
