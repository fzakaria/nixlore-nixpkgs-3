From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init ldc at 1.3.0, fix bootstrap dmd build, fix dtools test, run dmd-testsuite in checkPhase and fix Foundation framework
Date: Mon, 28 Aug 2017 19:11:15 +0000
Message-ID: <28635.rc135607733@nixpkgs.nixlore.dev>
In-Reply-To: <28635.patch.2a0f1ecdc810@nixpkgs.nixlore.dev>
References: <28635@nixpkgs.nixlore.dev> <28635.patch.2a0f1ecdc810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28635#discussion_r135607733
X-GitHub-Login: matthewbauer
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

It's been a while since I looked at this but I'm a little concerned at what this does. This may end up working, but I think it's a little hacky. "ApplicationServices" will already add cf-private as a framework and I think the reason this works is because clang will just use the first "CF" it finds (in this case cf-private). I think we need to look at just including cf-private in CF as that distinction doesn't really exist outside Nixpkgs.

/cc @copumpkin
