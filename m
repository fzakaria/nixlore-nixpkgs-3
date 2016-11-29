From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] updated rustBeta & rustNightly; renamed rustUnstable to rustNightly
Date: Tue, 29 Nov 2016 08:16:19 +0000
Message-ID: <20780.rc89958135@nixpkgs.nixlore.dev>
In-Reply-To: <20780.rc89957723@nixpkgs.nixlore.dev>
References: <20780@nixpkgs.nixlore.dev> <20780.rc89957723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20780#discussion_r89958135
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -97,11 +97,11 @@ stdenv.mkDerivation {
>      rm -vr src/test/run-make/linker-output-non-utf8 || true
>  
>      # Remove test targeted at LLVM 3.9 - https://github.com/rust-lang/rust/issues/36835
> -    rm -vr src/test/run-pass/issue-36023.rs || true
> +    rm -fvr src/test/run-pass/issue-36023.rs

feel free to revert these to lines but either way it is still a hack since we are using rustc.nix with 3 different revisions of rust.
