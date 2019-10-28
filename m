From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Znapzend improvements
Date: Mon, 28 Oct 2019 08:42:43 +0000
Message-ID: <72080.rc339447433@nixpkgs.nixlore.dev>
In-Reply-To: <72080.patch.f124b7addcc4@nixpkgs.nixlore.dev>
References: <72080@nixpkgs.nixlore.dev> <72080.patch.f124b7addcc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72080#discussion_r339447433
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/znapzend.nix b/nixos/modules/services/backup/znapzend.nix
> @@ -381,12 +399,22 @@ in
> [...]
>          serviceConfig = {
> +          # znapzendzetup --import apparently tries to connect to the backup
> +          # host 3 times with a timeout of 30 seconds, leading to a startup
> +          # delay of >90s when the host is down, which is just above the default
> +          # service timeout of 90 seconds. Increase the timeout so it doesn't
> +          # make the service fail in that case.
> +          TimeoutStartSec = 180;
> +          # Needs to have write access to ZFS

That doesn't necessarily require root (https://github.com/oetiker/znapzend/blob/master/README.md#running-by-an-unprivileged-user)
