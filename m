From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/mptcp: multipath TCP module
Date: Wed, 17 Apr 2019 07:13:16 +0000
Message-ID: <59342.rc276106563@nixpkgs.nixlore.dev>
In-Reply-To: <59342.rc275995278@nixpkgs.nixlore.dev>
References: <59342@nixpkgs.nixlore.dev> <59342.rc275995278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59342#discussion_r276106563
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mptcp/mptcp_up_raw b/nixos/modules/services/networking/mptcp/mptcp_up_raw
> @@ -0,0 +1,46 @@
> [...]
> +
> +# TODO remove
> +echo $PATH
> +env > /tmp/if_up_env
> +
> +RT_TABLE=/etc/iproute2/rt_tables
> +
> +if [ "$DEVICE_IFACE" = "lo" ]; then

Thanks for the comments, I can definitely improve the hook (copied from the mptcp wiki) and will do but it should already allow you to get started with mptcp (which is why I hurried with the PR :p ).
