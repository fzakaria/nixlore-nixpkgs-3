From: "Wekuz" <Wekuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] unpackerr: 0.16.1 -> 1.1.1, nixos/unpackerr: configure via environment variables
Date: Wed, 30 Dec 2026 17:27:40 +0000
Message-ID: <581672.rc5101011497@nixpkgs.nixlore.dev>
In-Reply-To: <581672.rc5100468588@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev> <581672.rc5100468588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672#discussion_r5101011497
X-GitHub-Login: Wekuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230172740.Oe7XLDDN2eC2eeHkUM1ewG8mlz_o63pmdS_H9PEtss4@z>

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

Resolved
