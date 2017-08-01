From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postage: init at 3.2.17 & add NixOS module
Date: Tue, 01 Aug 2017 00:11:13 +0000
Message-ID: <27796.rc130493423@nixpkgs.nixlore.dev>
In-Reply-To: <27796.rc130466347@nixpkgs.nixlore.dev>
References: <27796@nixpkgs.nixlore.dev> <27796.rc130466347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27796#discussion_r130493423
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -297,6 +297,7 @@
>        clickhouse = 278;
>        rslsync = 279;
>        minio = 280;
> +      postage = 281;

Static uids have a few legit use cases, for sure, but I'm not convinced by the predictability argument on its own. Enforcing ownership before use or at the transfer boundary seems much more robust, as it actually addresses the thing you care about.

How often will you be transferring data owned by this service between systems? Is it worth claiming a uid which can "never" be used again (if we're being literal about relying on static uids to preserve ownership in perpetuity) compared to the cost of `chown`'ing the data on first use? If it's very frequently transferred or changing ownership is very costly, then sure, but otherwise it seems wasteful/pointless.
