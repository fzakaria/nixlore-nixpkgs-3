From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init ldc at 1.3.0, fix bootstrap dmd build, fix dtools test, run dmd-testsuite in checkPhase and fix Foundation framework
Date: Sat, 02 Sep 2017 06:38:59 +0000
Message-ID: <28635.rc136690577@nixpkgs.nixlore.dev>
In-Reply-To: <28635.rc135607733@nixpkgs.nixlore.dev>
References: <28635@nixpkgs.nixlore.dev> <28635.rc135607733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28635#discussion_r136690577
X-GitHub-Login: ThomasMader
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

I added a comment to link to this PR because in here it explains why it is needed for ldc and a further reference to the other bug exists anyway.
