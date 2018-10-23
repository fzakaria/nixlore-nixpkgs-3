From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rng-tools: 5 -> 6.6, jitterentropy: init at 2.1.2
Date: Tue, 23 Oct 2018 17:02:30 +0000
Message-ID: <48843.rc227481629@nixpkgs.nixlore.dev>
In-Reply-To: <48843.patch.8ada6f6c468b@nixpkgs.nixlore.dev>
References: <48843@nixpkgs.nixlore.dev> <48843.patch.8ada6f6c468b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48843#discussion_r227481629
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jitterentropy/default.nix b/pkgs/development/libraries/jitterentropy/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  installFlags = [
> +    "PREFIX=$(out)"
> +  ];
> +
> +  meta = {
> +    description = "Provides a noise source using the CPU execution timing jitter";
> +    homepage = https://github.com/smuellerDD/jitterentropy-library;
> +    license = with stdenv.lib.licenses; [ gpl3 bsd3 ];

Upstream repo rather suggest BSD3 or GPL**2** (not GPL3)
