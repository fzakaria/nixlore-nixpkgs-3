From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: fix disabling of fragile test
Date: Mon, 12 Feb 2018 23:13:56 +0000
Message-ID: <34862.rc167716991@nixpkgs.nixlore.dev>
In-Reply-To: <34862.patch.ca74ad35f421@nixpkgs.nixlore.dev>
References: <34862@nixpkgs.nixlore.dev> <34862.patch.ca74ad35f421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34862#discussion_r167716991
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -86,7 +86,7 @@ stdenv.mkDerivation {
>  
>      # Disable fragile tests.
>      rm -vr src/test/run-make/linker-output-non-utf8 || true
> -    rm -vr src/test/run-make/issue-26092.rs || true

That explains why it didn't work. 😃
