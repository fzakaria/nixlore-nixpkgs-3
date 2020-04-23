From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] journald service docs: Add helpful comments about the journal getting full
Date: Thu, 23 Apr 2020 00:24:12 +0000
Message-ID: <85735.rc413421645@nixpkgs.nixlore.dev>
In-Reply-To: <85735.rc413279824@nixpkgs.nixlore.dev>
References: <85735@nixpkgs.nixlore.dev> <85735.rc413279824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85735#discussion_r413421645
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -604,6 +607,19 @@ in
>          interval) that is applied to all messages generated on the system.
>          This rate limiting is applied per-service, so that two services
>          which log do not interfere with each other's limit.
> +
> +        Note that the effective rate limit is multiplied with a factor derived

Ah, I hadn't grammar-checked that because I copy-pased that entire sentence straight from the `journald.conf` man page, which also has that incorrect grammar:

https://www.freedesktop.org/software/systemd/man/journald.conf.html

I agree that `multiplied by` is correct here, and will update it.
