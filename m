From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rng-tools: 5 -> 6.6, jitterentropy: init at 2.1.2
Date: Tue, 23 Oct 2018 17:02:54 +0000
Message-ID: <48843.rc227481763@nixpkgs.nixlore.dev>
In-Reply-To: <48843.patch.8ada6f6c468b@nixpkgs.nixlore.dev>
References: <48843@nixpkgs.nixlore.dev> <48843.patch.8ada6f6c468b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48843#discussion_r227481763
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rng-tools/default.nix b/pkgs/tools/security/rng-tools/default.nix
> @@ -1,24 +1,47 @@
> [...]
> +  name = "rng-tools-${version}";
> +  version = "6.6";
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/gkernel/${name}.tar.gz";
> +  src = fetchFromGitHub {
> +    owner = "nhorman";
> +    repo = "rng-tools";

(nitpick) why the blank line?
