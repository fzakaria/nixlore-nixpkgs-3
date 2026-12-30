From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] unpackerr: 0.16.1 -> 1.1.1, nixos/unpackerr: configure via environment variables
Date: Wed, 30 Dec 2026 16:43:53 +0000
Message-ID: <581672.rc5100590980@nixpkgs.nixlore.dev>
In-Reply-To: <581672.rc5100468588@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev> <581672.rc5100468588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672#discussion_r5100590980
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230164353.mZrem7zldD2By59HacPfLneeUTcf6gw5UskNhSuxU3g@z>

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

They read xtractr's RAR fixtures through `go list -m`, which doesn't work in vendor mode. It was either skip these or add `proxyVendor` to the package, but I didn't want to bloat it. I'll add a comment explaining the skips.

Also, happy to add you as a package maintainer too!
