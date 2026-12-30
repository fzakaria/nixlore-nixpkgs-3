From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] unpackerr: 0.16.1 -> 1.1.1, nixos/unpackerr: configure via environment variables
Date: Wed, 30 Dec 2026 17:01:06 +0000
Message-ID: <581672.rc5100755373@nixpkgs.nixlore.dev>
In-Reply-To: <581672.rc5100468588@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev> <581672.rc5100468588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672#discussion_r5100755373
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230170106.Y3dAusoQOW3oaTOjkQLyTP__ruQK5i3EfEMDb374Es8@z>

> diff --git a/pkgs/by-name/un/unpackerr/package.nix b/pkgs/by-name/un/unpackerr/package.nix
> @@ -29,12 +39,46 @@ buildGo127Module (finalAttrs: {
> [...]
> +  checkFlags =
> +    let
> +      skippedTests = [
> +        "TestExtractCompletedDownloadQueuesWhenRARSetCompletes"
> +        "TestExtractCompletedDownloadRetryQueuesWholeRAR"
> +        "TestExtractCompletedDownloadRetryWaitsOnShortRAR"
> +        "TestRescanExtractsLateRARSet"
> +      ];

Code comment added.
