From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Sun, 19 Nov 2017 11:55:29 +0000
Message-ID: <31150.rc151862356@nixpkgs.nixlore.dev>
In-Reply-To: <31150.patch.fc84be39c6b1@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.patch.fc84be39c6b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r151862356
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/carnix.nix b/pkgs/build-support/rust/carnix.nix
> @@ -0,0 +1,533 @@
> [...]
> +  aho_corasick_0_6_3 = aho_corasick_0_6_3_ {
> +    dependencies = [ memchr_1_0_2 ];
> +  };
> +  ansi_term_0_9_0 = ansi_term_0_9_0_ {};
> +  atty_0_2_3 = atty_0_2_3_ {
> +    dependencies = (if buildPlatform.parsed.kernel.name == "redox" then [ termion_1_5_1 ] else [])
> +      ++ (if (buildPlatform.parsed.kernel.name == "linux" || buildPlatform.parsed.kernel.name == "darwin") then [ libc_0_2_33 ] else [])
> +      ++ (if buildPlatform.parsed.kernel.name == "windows" then [ kernel32_sys_0_2_2 winapi_0_2_8 ] else []);

I have sent you a patch in https://nest.pijul.com/pmeunier/nix-rust/discussions/7#c65f0cc6-f417-44ae-8781-3a17956a8b47, that make these expression a bit more readable.
