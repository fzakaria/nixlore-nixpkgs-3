From: "FlorentBecker" <FlorentBecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: 1.15.0 -> 1.17.0
Date: Wed, 31 May 2017 14:18:22 +0000
Message-ID: <26275.rc119367438@nixpkgs.nixlore.dev>
In-Reply-To: <26275.patch.1e0866e06483@nixpkgs.nixlore.dev>
References: <26275@nixpkgs.nixlore.dev> <26275.patch.1e0866e06483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26275#discussion_r119367438
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
> @@ -9,29 +9,29 @@ let
> [...]
>      forceBundledLLVM = false;
>      configureFlags = [ "--release-channel=stable" ];
> -    srcRev = "021bd294c039bd54aa5c4aa85bcdffb0d24bc892";
> -    srcSha = "1dp7cjxj8nv960jxkq3p18agh9bpfb69ac14x284jmhwyksim3y7";
> +
> +    shortVersion = "1.17.0";
> +    src = fetchurl {
> +      url = "https://static.rust-lang.org/dist/rustc-${shortVersion}-src.tar.gz";

likewise, shortVersion is not in scope here, I think the enclosing set should be `rec`
