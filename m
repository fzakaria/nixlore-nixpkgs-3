From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Disable nscd caching
Date: Wed, 12 Dec 2018 14:25:15 +0000
Message-ID: <50316.rc241033017@nixpkgs.nixlore.dev>
In-Reply-To: <50316.rc241031928@nixpkgs.nixlore.dev>
References: <50316@nixpkgs.nixlore.dev> <50316.rc241031928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50316#discussion_r241033017
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nscd.conf b/nixos/modules/services/system/nscd.conf
> @@ -4,25 +4,41 @@ paranoia                no
>  debug-level             0
>  
>  enable-cache            passwd          yes

As eelco mentioned, this would have a serious performance penalty. so I don't want to change it until #51911 is implemented.     I think this is a good compromise where people do not get failed lookups when switching networks, but do also have performance. Until we figure out the resolved business
