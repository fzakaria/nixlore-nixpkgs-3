From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8: fixes darwin build
Date: Tue, 16 May 2017 20:22:17 +0000
Message-ID: <25837.rc116847617@nixpkgs.nixlore.dev>
In-Reply-To: <25837.patch.3de66330cd7e@nixpkgs.nixlore.dev>
References: <25837@nixpkgs.nixlore.dev> <25837.patch.3de66330cd7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25837#discussion_r116847617
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10198,6 +10198,7 @@ with pkgs;
>  
>    v8 = callPackage ../development/libraries/v8 {
>      inherit (python2Packages) python gyp;
> +    libtool = darwin.cctools;

This name seems a bit confusing because it will get confused with GNU lib tool. How about just calling it "cctools" instead?
