From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kops: remove old versions
Date: Mon, 27 Apr 2020 09:53:06 +0000
Message-ID: <86112.rc415673022@nixpkgs.nixlore.dev>
In-Reply-To: <86112.rc415646594@nixpkgs.nixlore.dev>
References: <86112@nixpkgs.nixlore.dev> <86112.rc415646594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86112#discussion_r415673022
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25438,12 +25438,10 @@ in
>  
>    kontemplate = callPackage ../applications/networking/cluster/kontemplate { };
>  
> +  # Only keep the last three minor versions around that correspond to the last three supported kubernetes versions:
> +  # https://kubernetes.io/docs/setup/release/version-skew-policy/#supported-versions
>    inherit (callPackage ../applications/networking/cluster/kops {})
>      mkKops

Agreed in principle, with one exception:
Every once in a while, there will be an update that will be more complex than just bumping the k8s version, eg. the etcd 2 -> 3 migration. For these, the typical advice is to not skip updating to that specific version because it's the only version where you can be reasonably sure it's well tested (eg. jumping from 1.11 to 1.16 is probably not tested by anyone).
So we should make sure that depending on what the upgrade instructions say, to keep the least minimum version around to ensure that upgrading your Nix(OS) version is safe in that sense.
