From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] darwin-frameworks: remove CF references
Date: Mon, 17 Jun 2019 22:59:16 +0000
Message-ID: <63381.rc294550707@nixpkgs.nixlore.dev>
In-Reply-To: <63381.patch.8ea702a484b8@nixpkgs.nixlore.dev>
References: <63381@nixpkgs.nixlore.dev> <63381.patch.8ea702a484b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63381#discussion_r294550707
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
> @@ -2,79 +2,79 @@
> [...]
>    EventKit                = [];
>    ExceptionHandling       = [];
>    FWAUserLib              = [];
> -  ForceFeedback           = [ CF IOKit ];
> -  Foundation              = [ cf-private libobjc Security ApplicationServices SystemConfiguration ];
> -  GLKit                   = [ CF ];
> +  ForceFeedback           = [ IOKit ];
> +  Foundation              = [ libobjc CoreFoundation Security ApplicationServices SystemConfiguration ];

I think that with this we can actually get rid of most of the remaining cf-private references, as well as some of the [ugly cflags](https://search.nix.gsc.io/?q=%5C%24%7BCoreFoundation%7D%2F&i=nope&files=&repos=) workaround needed before because of missing symbols.
