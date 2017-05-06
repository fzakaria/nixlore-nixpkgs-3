From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tw-rs: init at 0.1.26
Date: Sat, 06 May 2017 07:15:46 +0000
Message-ID: <25514.rc115114847@nixpkgs.nixlore.dev>
In-Reply-To: <25514.patch.4dd466bc0eae@nixpkgs.nixlore.dev>
References: <25514@nixpkgs.nixlore.dev> <25514.patch.4dd466bc0eae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25514#discussion_r115114847
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tw-rs/default.nix b/pkgs/misc/tw-rs/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  buildInputs = [ perl zlib openssl ];
> +
> +  depsSha256 = "1lg1jh6f9w28i94vaj62r859g6raalxmxabvw7av6sqr0hr56p05";
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -p target/release/tw $out/bin/
> +  '';

I was able to remove this phase, when building the package
