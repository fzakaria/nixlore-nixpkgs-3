From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/mptcp: multipath TCP module
Date: Wed, 17 Apr 2019 07:48:10 +0000
Message-ID: <59342.rc276117361@nixpkgs.nixlore.dev>
In-Reply-To: <59342.patch.6c1e6d4c300a@nixpkgs.nixlore.dev>
References: <59342@nixpkgs.nixlore.dev> <59342.patch.6c1e6d4c300a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59342#discussion_r276117361
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mptcp/mptcp_up_raw b/nixos/modules/services/networking/mptcp/mptcp_up_raw
> @@ -0,0 +1,46 @@
> [...]
> +if [ "$DEVICE_IFACE" = "lo" ]; then
> +
> +	logger -p user.debug -t mptcp "if localhost or $MODE then abort "
> +	exit 0
> +fi
> +
> +if [ -z "$DEVICE_IFACE" ]; then
> +	logger -p user.warn -t mptcp "invalid $DEVICE_IFACE"

Is logging to stdout/stderr not better so it would end up in the journald log of network manager?
