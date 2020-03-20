From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/graphite: fix + cleanups
Date: Fri, 20 Mar 2020 17:47:35 +0000
Message-ID: <83005.rc395797569@nixpkgs.nixlore.dev>
In-Reply-To: <83005.rc395778271@nixpkgs.nixlore.dev>
References: <83005@nixpkgs.nixlore.dev> <83005.rc395778271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83005#discussion_r395797569
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/graphite.nix b/nixos/modules/services/monitoring/graphite.nix
> @@ -344,49 +340,6 @@ in {
>        };
>      };
>  
> -    pager = {

Last release for graphite-pager is from 2016 (https://pypi.org/project/graphitepager/), and the upstream github repository does not even exist anymore (https://github.com/seatgeek/graphite-pager).

From this, I think it is safe to assume that this is dead.

I could however have a look at `mkRemovedOptionModule` to properly document it (even if I am pretty sure no one is using it anymore, so it will not break for anyone)
