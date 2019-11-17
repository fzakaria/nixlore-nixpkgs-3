From: "killercup" <killercup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-fuzz: 0.5.3 -> 0.5.4
Date: Sun, 17 Nov 2019 19:39:23 +0000
Message-ID: <73576.rc347154796@nixpkgs.nixlore.dev>
In-Reply-To: <73576.patch.2966c496787e@nixpkgs.nixlore.dev>
References: <73576@nixpkgs.nixlore.dev> <73576.patch.2966c496787e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73576#discussion_r347154796
X-GitHub-Login: killercup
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

Oh, sorry, just noticed the stray tabs here. That's what I get for not having my vim config on the other laptop, I guess!

Let me know if/how to fix this without triggering a full CI run.
