From: "Sander-Mirck" <Sander-Mirck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apery: fix build by using material evaluator
Date: Wed, 16 Dec 2026 19:36:30 +0000
Message-ID: <603340.rc4952009804@nixpkgs.nixlore.dev>
In-Reply-To: <603340.rc4951959220@nixpkgs.nixlore.dev>
References: <603340@nixpkgs.nixlore.dev> <603340.rc4951959220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603340#discussion_r4952009804
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apery/package.nix b/pkgs/by-name/ap/apery/package.nix
> @@ -16,10 +16,18 @@ rustPlatform.buildRustPackage {
>      repo = "apery_rust";
>      rev = "8e64bc427bff033a38f1b60b9013ad2d62f88db7";
>      hash = "sha256-Y8IBZISutXNgbuc7/qhNoiwYDCP6M9ukhu48t3oZM18=";
> -    # The submodule includes evaluation files for the installCheckPhase
> -    fetchSubmodules = true;

Thanks, #603374 looks like the better fix, since it keeps kppt working. I'll close this one.
