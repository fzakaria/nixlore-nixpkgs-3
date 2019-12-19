From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.snap-server: patch for network >= 3.0
Date: Thu, 19 Dec 2019 02:09:33 +0000
Message-ID: <75882.rc359657371@nixpkgs.nixlore.dev>
In-Reply-To: <75882.rc359647127@nixpkgs.nixlore.dev>
References: <75882@nixpkgs.nixlore.dev> <75882.rc359647127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75882#discussion_r359657371
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1327,4 +1327,15 @@ self: super: {
> [...]
> +    patches = [(pkgs.fetchpatch {
> +      url = https://github.com/snapframework/snap-server/pull/126/commits/4338fe15d68e11e3c7fd0f9862f818864adc1d45.patch;
> +      sha256 = "1nlw9lckm3flzkmhkzwc7zxhdh9ns33w8p8ds8nf574nqr5cr8bv";
> +    })
> +    (pkgs.fetchpatch {
> +      url = https://github.com/snapframework/snap-server/pull/126/commits/410de2df123b1d56b3093720e9c6a1ad79fe9de6.patch;
> +      sha256 = "08psvw0xny64q4bw1nwg01pkzh01ak542lw6k1ps7cdcwaxk0n94";
> +    })];

Wasn't sure if that was necessary given that the patch URLs contain the PR URL, but, done now!  :)
