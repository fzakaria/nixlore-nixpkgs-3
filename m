From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim-youcompleteme: fix python interpreter
Date: Sat, 09 Nov 2019 08:03:54 +0000
Message-ID: <73081.rc344433889@nixpkgs.nixlore.dev>
In-Reply-To: <73081.rc344408113@nixpkgs.nixlore.dev>
References: <73081@nixpkgs.nixlore.dev> <73081.rc344408113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73081#discussion_r344433889
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8606,6 +8606,7 @@ in
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
>    rustracerd = callPackage ../development/tools/rust/racerd {
> +    inherit (rustPackages_1_38_0) rustPlatform;

racerd is one of the dependencies used for rust conpletion, which broke with the recent update
