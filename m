From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netadata: enable simple sandboxing
Date: Sat, 16 May 2020 07:29:40 +0000
Message-ID: <87867.rc426128428@nixpkgs.nixlore.dev>
In-Reply-To: <87867.patch.2f6a18af5a76@nixpkgs.nixlore.dev>
References: <87867@nixpkgs.nixlore.dev> <87867.patch.2f6a18af5a76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87867#discussion_r426128428
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -158,11 +148,31 @@ in {
> [...]
> +        # Capabilities
> +        CapabilityBoundingSet = [ "CAP_DAC_OVERRIDE" "CAP_DAC_READ_SEARCH" "CAP_SETPCAP" "CAP_SYS_ADMIN" "CAP_SYS_PTRACE" "CAP_NET_RAW" ];
> +        # Sandboxing
> +        ProtectSystem = "full";
> +        ProtectHome = "read-only";
> +        PrivateTmp = true;
> +        ProtectControlGroups = true;
> +        PrivateMounts = true;

Does this option still ensures that netdata see mounts that have been added after the service was started?
