From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piwik & piwik service: init at 3.0.4
Date: Tue, 13 Jun 2017 11:44:34 +0000
Message-ID: <26073.rc121652989@nixpkgs.nixlore.dev>
In-Reply-To: <26073.rc121554490@nixpkgs.nixlore.dev>
References: <26073@nixpkgs.nixlore.dev> <26073.rc121554490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26073#discussion_r121652989
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -295,6 +295,7 @@
>        aria2 = 277;
>        clickhouse = 278;
>        rslsync = 279;
> +      piwik = 280;

The most clear-cut use for static uids is if you need to refer to a user before the user/uid mapping is established. Otherwise, you need to make a judgement about the kind of data the daemon generates, whether you'd transfer the data between hosts, whether ownership can be easily fixed up, what the privacy or security implications would be if the data ended up being owned (however transiently) by another user etc.

Relying on static uids to maintain ownership invariants is fragile imo (it won't help if you transfer data to a non-NixOS host, for example). Better to have code that enforces invariants you care about directly. 

Now, I don't mean to say you should overthink this but there should be *a* reason for doing it :)
