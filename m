From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitAndTools.gitin: init at 0.27.8
Date: Wed, 29 Apr 2020 17:29:56 +0000
Message-ID: <86070.rc417488167@nixpkgs.nixlore.dev>
In-Reply-To: <86070.patch.882000f2b8c5@nixpkgs.nixlore.dev>
References: <86070@nixpkgs.nixlore.dev> <86070.patch.882000f2b8c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86070#discussion_r417488167
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11750,6 +11752,16 @@ in
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
>  
> +  libgit2_0_27 = libgit2.overrideAttrs (oldAttrs: rec {
> +    version = "0.27.8";

This version is insecure. You need to update to https://github.com/libgit2/libgit2/releases/tag/v0.27.10, or better https://github.com/libgit2/libgit2/releases/tag/v1.0.0.
