From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: 3.32.0 -> 4.2.0, switch to rust runtime
Date: Mon, 12 Oct 2026 18:40:47 +0000
Message-ID: <572500.rc4251264441@nixpkgs.nixlore.dev>
In-Reply-To: <572500.patch.609019ea6457@nixpkgs.nixlore.dev>
References: <572500@nixpkgs.nixlore.dev> <572500.patch.609019ea6457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572500#discussion_r4251264441
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261012184047.Rvfd-8CT7qPW6vxbKrib_GBlVQ3K4_-OzkzTHtGWpRU@z>

> diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
> @@ -1,18 +1,37 @@
> [...]
>    stdenv,
>    virtiofsd,
> -  yq-go,
> +  # Build the built-in Dragonball hypervisor.
> +  withDragonball ? true,
> +  # Replace the hardcoded /usr/sbin/{useradd,userdel,nologin} paths used by
> +  # rootless hypervisors with the ones from `shadow`. This patches the source.
> +  patchShadowPaths ? false,

Why do we need this option?
