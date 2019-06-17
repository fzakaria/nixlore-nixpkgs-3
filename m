From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] darwin-frameworks: remove CF references
Date: Mon, 17 Jun 2019 21:35:59 +0000
Message-ID: <63381.rc294528263@nixpkgs.nixlore.dev>
In-Reply-To: <63381.rc294527279@nixpkgs.nixlore.dev>
References: <63381@nixpkgs.nixlore.dev> <63381.rc294527279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63381#discussion_r294528263
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
> @@ -2,79 +2,79 @@
> [...]
>    DiscRecordingUI         = [];
> -  DiskArbitration         = [ CF IOKit ];
> +  DiskArbitration         = [ IOKit ];
>    EventKit                = [];
>    ExceptionHandling       = [];
>    FWAUserLib              = [];
> -  ForceFeedback           = [ CF IOKit ];
> -  Foundation              = [ cf-private libobjc Security ApplicationServices SystemConfiguration ];

Can you elaborate? Currently we have darwin.CF, darwin.cf-private and frameworks.CoreFoundation. Using either of the three explicitly here means the others can't be used in builds without messing with flag ordering which I can't get to work for some reason.
