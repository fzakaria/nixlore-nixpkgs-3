From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/mptcp: multipath TCP module
Date: Wed, 17 Apr 2019 07:50:47 +0000
Message-ID: <59342.rc276118247@nixpkgs.nixlore.dev>
In-Reply-To: <59342.rc276117361@nixpkgs.nixlore.dev>
References: <59342@nixpkgs.nixlore.dev> <59342.rc276117361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59342#discussion_r276118247
X-GitHub-Login: teto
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

logger also ends up in journald. I used it because it was in the base example and seemed good enough: like you can set debug levels and a keyword to grep to ("mptcp" here). Now that I am looking to upstream, stdout/stderr may be better.
