From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: 3.32.0 -> 4.5.0, switch to runtime-rs
Date: Fri, 18 Dec 2026 07:08:42 +0000
Message-ID: <572500.rc4974089337@nixpkgs.nixlore.dev>
In-Reply-To: <572500.rc4251264441@nixpkgs.nixlore.dev>
References: <572500@nixpkgs.nixlore.dev> <572500.rc4251264441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572500#discussion_r4974089337
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218070842.fE1fAgIp-wzGAHoPr-piiTmu75WskLp7ZQeDFj44NDA@z>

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

With `rootless = true` in the config, runtime-rs runs the hypervisor as a throwaway user for each sandbox. It creates and removes that user by calling useradd, userdel and nologin, and it only looks for them at hardcoded FHS paths.
