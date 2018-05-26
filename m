From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kubernetes: 1.9.7 -> 1.10.3
Date: Sat, 26 May 2018 13:59:27 +0000
Message-ID: <41073.rc191049491@nixpkgs.nixlore.dev>
In-Reply-To: <41073.rc191046602@nixpkgs.nixlore.dev>
References: <41073@nixpkgs.nixlore.dev> <41073.rc191046602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41073#discussion_r191049491
X-GitHub-Login: azazel75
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

It's customnary in Docker containers: logs are then managed using logging drivers and aggregated using dedicated services. The alternative would be for the spawned process to write to files (as there's probably no logging daemon running in the container), but that approach brings up the issue of using a PersistentVolume just for the logs, which is far more invasive as a choice, in my opinion.
