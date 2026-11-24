From: "asosnovsky" <asosnovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ds4: init at 0-unstable-2026-09-16
Date: Tue, 24 Nov 2026 17:36:39 +0000
Message-ID: <565378.rc4684045759@nixpkgs.nixlore.dev>
In-Reply-To: <565378.rc4115670995@nixpkgs.nixlore.dev>
References: <565378@nixpkgs.nixlore.dev> <565378.rc4115670995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565378#discussion_r4684045759
X-GitHub-Login: asosnovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124173639.eEKGjqpNIWZlZRt3YBRu8ayxhuCaEkTxdX-Tl0nTTBo@z>

> diff --git a/nixos/modules/services/misc/ds4.nix b/nixos/modules/services/misc/ds4.nix
> @@ -0,0 +1,320 @@
> [...]
> +          RestrictRealtime = true;
> +          RestrictSUIDSGID = true;
> +          RestrictAddressFamilies = [
> +            "AF_INET"
> +            "AF_INET6"
> +            "AF_UNIX"
> +          ];
> +          SupplementaryGroups = [ "render" ]; # for rocm to access /dev/dri/renderD* devices

At runtime the unit already allows the NVIDIA and ROCm device nodes through `DeviceAllow`. I moved `render` membership onto the default `ds4` account as suggested. When someone selects an existing account, the unit grants that group to the service process so it can open the render device without changing the account’s groups for other processes.
