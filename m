From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: 1.0.13 -> 2.1.0-1
Date: Wed, 13 Nov 2019 17:02:28 +0000
Message-ID: <73353.rc345882489@nixpkgs.nixlore.dev>
In-Reply-To: <73353.rc345877087@nixpkgs.nixlore.dev>
References: <73353@nixpkgs.nixlore.dev> <73353.rc345877087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73353#discussion_r345882489
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/zcash/librustzcash/default.nix b/pkgs/applications/blockchains/zcash/librustzcash/default.nix
> @@ -2,28 +2,30 @@
> [...]
>      mkdir -p $out/lib
>      cp target/release/librustzcash.a $out/lib/
>      mkdir -p $out/include
> -    cp include/librustzcash.h $out/include/
> +    cp librustzcash/include/librustzcash.h $out/include/
>    '';
>  
> +  doCheck = false;

It is not. I should have added a comment in hindsight. Without this line, it runs `cargo test` in their rust workspace. These appear quite substantial (and single threaded) - I left them running for the best part of yesterday on my pc before giving up and going to bed, hence why I felt it best to disable them.
