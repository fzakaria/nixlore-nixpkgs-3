From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Expose custom Rust registry versions
Date: Wed, 14 Jun 2017 22:15:55 +0000
Message-ID: <26582.rc122078397@nixpkgs.nixlore.dev>
In-Reply-To: <26582.patch.b42b6fd2b4fb@nixpkgs.nixlore.dev>
References: <26582@nixpkgs.nixlore.dev> <26582.patch.b42b6fd2b4fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26582#discussion_r122078397
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5770,6 +5770,8 @@ with pkgs;
>      inherit (darwin) apple_sdk;
>    };
>  
> +  makeRustRegistry = import ./rust-packages.nix;

I think `callPackage` does a little bit more then just `import`
