From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kops: remove old versions
Date: Mon, 27 Apr 2020 09:14:05 +0000
Message-ID: <86112.rc415646594@nixpkgs.nixlore.dev>
In-Reply-To: <86112.patch.4cc520ba0fcb@nixpkgs.nixlore.dev>
References: <86112@nixpkgs.nixlore.dev> <86112.patch.4cc520ba0fcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86112#discussion_r415646594
X-GitHub-Login: Mic92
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

If you rely on outdated kubernetes cluster versions, there is still a `mkKops` function, which should be easy to use.
