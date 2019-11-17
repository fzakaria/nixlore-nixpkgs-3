From: "spacekookie" <spacekookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-fuzz: 0.5.3 -> 0.5.4
Date: Sun, 17 Nov 2019 21:24:29 +0000
Message-ID: <73576.rc347160444@nixpkgs.nixlore.dev>
In-Reply-To: <73576.rc347154796@nixpkgs.nixlore.dev>
References: <73576@nixpkgs.nixlore.dev> <73576.rc347154796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73576#discussion_r347160444
X-GitHub-Login: spacekookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-fuzz/default.nix b/pkgs/development/tools/rust/cargo-fuzz/default.nix
> @@ -2,28 +2,16 @@
> [...]
> -    in
> -    runCommand "cargo-fuzz-src" {} ''
> -      cp -R ${source} $out
> -      chmod +w $out
> -      cp ${cargo-lock} $out/Cargo.lock
> -    '';
> +  src = fetchFromGitHub {
> +		owner = "rust-fuzz";

A full CI run only happens when someone asks ofBorg to do it (or you have permissions). So don't worry about fixing it: hydra will only check if your stuff evaluates (and some other stuff)
