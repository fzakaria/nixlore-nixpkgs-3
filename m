From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix ldc
Date: Sun, 12 May 2019 14:32:59 +0000
Message-ID: <61354.rc283139622@nixpkgs.nixlore.dev>
In-Reply-To: <61354.patch.074be2ff85c3@nixpkgs.nixlore.dev>
References: <61354@nixpkgs.nixlore.dev> <61354.patch.074be2ff85c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61354#discussion_r283139622
X-GitHub-Login: c0bw3b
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

Maybe one more comment above to explain why, link to last relevant issue, and explaining it can probably be changed to default LLVM7 on update to 1.16 ?
