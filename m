From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/mptcp: multipath TCP module
Date: Tue, 16 Apr 2019 21:08:42 +0000
Message-ID: <59342.rc275993494@nixpkgs.nixlore.dev>
In-Reply-To: <59342.patch.6c1e6d4c300a@nixpkgs.nixlore.dev>
References: <59342@nixpkgs.nixlore.dev> <59342.patch.6c1e6d4c300a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59342#discussion_r275993494
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mptcp/mptcp_up_raw b/nixos/modules/services/networking/mptcp/mptcp_up_raw
> @@ -0,0 +1,46 @@
> [...]
> +if [ `grep "$DEVICE_IFACE" "$RT_TABLE" | wc -l` -eq 0 ]; then
> +	logger -p user.info -t mptcp "Adding new routing table $DEVICE_IFACE"
> +	NUM=$(wc -l < "$RT_TABLE")
> +	echo "$NUM  $DEVICE_IFACE" >> "$RT_TABLE"
> +fi
> +
> +if [ "$DHCP4_IP_ADDRESS" ]; then
> +	SUBNET=`echo $IP4_ADDRESS_0 | cut -d \   -f 1 | cut -d / -f 2`

Extract this code to a function with a meaningful name, because it's duplicated below.
