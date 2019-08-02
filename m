From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Use openssl 1.1 by default
Date: Fri, 02 Aug 2019 08:50:24 +0000
Message-ID: <22357.rc310039545@nixpkgs.nixlore.dev>
In-Reply-To: <22357.rc310031026@nixpkgs.nixlore.dev>
References: <22357@nixpkgs.nixlore.dev> <22357.rc310031026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22357#discussion_r310039545
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/kbfs.nix b/nixos/modules/services/network-filesystems/kbfs.nix
> @@ -48,6 +48,7 @@ in {
>        requires = [ "keybase.service" ];
>        after = [ "keybase.service" ];
>        path = [ "/run/wrappers" ];
> +      unitConfig.ConditionUser = "!@system";

I think this only in here because of a funky rebase that brings in lot of unrelated commits.
