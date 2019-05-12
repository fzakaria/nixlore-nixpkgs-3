From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix ldc
Date: Sun, 12 May 2019 14:59:37 +0000
Message-ID: <61354.rc283140667@nixpkgs.nixlore.dev>
In-Reply-To: <61354.rc283139622@nixpkgs.nixlore.dev>
References: <61354@nixpkgs.nixlore.dev> <61354.rc283139622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61354#discussion_r283140667
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ldc/default.nix b/pkgs/development/compilers/ldc/default.nix
> @@ -83,7 +83,7 @@ stdenv.mkDerivation rec {
>    ++ stdenv.lib.optional (!bootstrapVersion && stdenv.hostPlatform.isDarwin) [
>      # https://github.com/NixOS/nixpkgs/issues/57120
>      # https://github.com/NixOS/nixpkgs/pull/59197#issuecomment-481972515
> -    llvm
> +    llvm_5

I don't think that is necessary because it's just the bootstrap compiler which needs to use llvm5, the final ldc already uses llvm8.
This bootstrap compiler needs to go away soon anyway as it is already the case that compiling ldc with that leads to a compiler without all the possible features now.
Because of that I don't think the ldc developers will put a lot of effort into backporting stuff to the bootstrap branch and that would be necessary to fix that bug.
I already planned to get rid of this bootstrap compiler.
