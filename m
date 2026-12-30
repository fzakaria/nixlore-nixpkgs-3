From: "Wekuz" <Wekuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] unpackerr: 0.16.1 -> 1.1.1, nixos/unpackerr: configure via environment variables
Date: Wed, 30 Dec 2026 16:51:57 +0000
Message-ID: <581672.rc5100666891@nixpkgs.nixlore.dev>
In-Reply-To: <581672.rc5100468588@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev> <581672.rc5100468588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672#discussion_r5100666891
X-GitHub-Login: Wekuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230165157.6PyLVynLwm7wEugVzz0atPhqqYoY2mKzQZXH4AouCqQ@z>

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

Didn't notice the comment in the PR description, a code comment would help.
No need to me add as the maintainer to the package as maintaining this seems to be already much to me (your PR waited for me a pretty long time). I am the maintainer of this purely because Unpackerr didn't have a service module when I started with NixOS, so I wrote it myself. Fortunately the package already existed so I didn't need to deal with that. I might add myself as the maintainer to the package someday if I see myself having a lot of time, but currently it's unrealistic.
