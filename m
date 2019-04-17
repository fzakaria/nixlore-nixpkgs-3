From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/mptcp: multipath TCP module
Date: Wed, 17 Apr 2019 07:52:04 +0000
Message-ID: <59342.rc276118678@nixpkgs.nixlore.dev>
In-Reply-To: <59342.rc276116382@nixpkgs.nixlore.dev>
References: <59342@nixpkgs.nixlore.dev> <59342.rc276116382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59342#discussion_r276118678
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mptcp/mptcp_up_raw b/nixos/modules/services/networking/mptcp/mptcp_up_raw
> @@ -0,0 +1,46 @@
> [...]
> +	exit 0
> +fi
> +
> +
> +if [ `grep "$DEVICE_IFACE" "$RT_TABLE" | wc -l` -eq 0 ]; then
> +	logger -p user.info -t mptcp "Adding new routing table $DEVICE_IFACE"
> +	NUM=$(wc -l < "$RT_TABLE")
> +	echo "$NUM  $DEVICE_IFACE" >> "$RT_TABLE"

One big motivation for these multipath solutions (multipath QUIC/MPTCP/SCTP) is to deal with mobility scenarios so you need to handle dynamic usecases.
