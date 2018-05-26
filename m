From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kubernetes: 1.9.7 -> 1.10.3
Date: Sat, 26 May 2018 11:39:18 +0000
Message-ID: <41073.rc191046602@nixpkgs.nixlore.dev>
In-Reply-To: <41073.patch.55fa98dd7665@nixpkgs.nixlore.dev>
References: <41073@nixpkgs.nixlore.dev> <41073.patch.55fa98dd7665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41073#discussion_r191046602
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/dns.nix b/nixos/modules/services/cluster/kubernetes/dns.nix
> @@ -205,24 +206,24 @@ in {
> [...]
> -                    successThreshold = 1;
>                      timeoutSeconds = 5;
> +                    successThreshold = 1;
> +                    failureThreshold = 5;
>                    };
> +                  args = [
> +                    "--v=2"
> +                    "--logtostderr"

Motivation for logging to stderr is missing. For production services, I almost never want to do that.
