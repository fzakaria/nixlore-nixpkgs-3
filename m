From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firejail: add wrappedPackages option
Date: Sat, 29 Sep 2018 18:45:48 +0000
Message-ID: <45469.rc221436601@nixpkgs.nixlore.dev>
In-Reply-To: <45469.patch.a85e19bc6a81@nixpkgs.nixlore.dev>
References: <45469@nixpkgs.nixlore.dev> <45469.patch.a85e19bc6a81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45469#discussion_r221436601
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
> @@ -20,13 +19,37 @@ let
>      '';
>    };
>  
> +  wrappedPkgs = map (pkg:

I think naming here is a little confusing. wrappedPkgs vs wrappedPackages seems like they should be the same thing (although I suppose it's not any worse than wrappedBins vs wrappedBinaries).
