From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init ldc at 1.3.0, fix bootstrap dmd build, fix dtools test, run dmd-testsuite in checkPhase and fix Foundation framework
Date: Mon, 28 Aug 2017 22:39:56 +0000
Message-ID: <28635.rc135653360@nixpkgs.nixlore.dev>
In-Reply-To: <28635.rc135607733@nixpkgs.nixlore.dev>
References: <28635@nixpkgs.nixlore.dev> <28635.rc135607733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28635#discussion_r135653360
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
> @@ -46,7 +46,7 @@ with frameworks; with libs; {
>    ExceptionHandling       = [];
>    FWAUserLib              = [];
>    ForceFeedback           = [ CF IOKit ];
> -  Foundation              = [ CF libobjc Security ApplicationServices SystemConfiguration ];
> +  Foundation              = [ cf-private CF libobjc Security ApplicationServices SystemConfiguration ];

If you're going to add it, please comment why it was needed. In a slightly more ideal world, `cf-private` wouldn't really exist at all, so I want to keep track of what requires it and why (even just as a link to the other ticket).
