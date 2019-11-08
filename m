From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim-youcompleteme: fix python interpreter
Date: Fri, 08 Nov 2019 23:44:33 +0000
Message-ID: <73081.rc344408113@nixpkgs.nixlore.dev>
In-Reply-To: <73081.patch.896ccae5d062@nixpkgs.nixlore.dev>
References: <73081@nixpkgs.nixlore.dev> <73081.patch.896ccae5d062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73081#discussion_r344408113
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8606,6 +8606,7 @@ in
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
>    rustracerd = callPackage ../development/tools/rust/racerd {
> +    inherit (rustPackages_1_38_0) rustPlatform;

Is this a related change?
