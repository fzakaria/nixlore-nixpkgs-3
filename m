From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] updated rustBeta & rustNightly; renamed rustUnstable to rustNightly
Date: Tue, 29 Nov 2016 08:12:58 +0000
Message-ID: <20780.rc89957723@nixpkgs.nixlore.dev>
In-Reply-To: <20780.patch.c73a9d69763b@nixpkgs.nixlore.dev>
References: <20780@nixpkgs.nixlore.dev> <20780.patch.c73a9d69763b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20780#discussion_r89957723
X-GitHub-Login: the-kenny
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

Is there a chance we can get the `|| true` version? To me it feels more explicit like "Try to remove it but we don't care if it fails" which is what these lines are supposed to do. Same in line 104.
