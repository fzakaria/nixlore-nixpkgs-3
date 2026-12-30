From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard-networkd: fix endpoint refresh with immutable /etc
Date: Wed, 30 Dec 2026 15:27:11 +0000
Message-ID: <608378.rc5099836816@nixpkgs.nixlore.dev>
In-Reply-To: <608378.rc5099284403@nixpkgs.nixlore.dev>
References: <608378@nixpkgs.nixlore.dev> <608378.rc5099284403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608378#discussion_r5099836816
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230152711.tpGAlrQ-QzUVU-9x0kh0O4-ktI6qZW8QT8eRSVAK0U4@z>

> diff --git a/nixos/tests/wireguard/dynamic-refresh.nix b/nixos/tests/wireguard/dynamic-refresh.nix
> @@ -72,6 +72,8 @@ in
>            };
>          };
>  
> +        networking.extraHosts = lib.mkOverride 60 "192.168.1.${toString nodes.server.virtualisation.test.nodeNumber} server";

The problem is that the test driver adds the addresses from all shared vlans to `/etc/hosts`. So `server` resolves to both vlans and there's a fair chance that wireguard starts out on either vlan 1 or 2. So taking eth1 down has a good chance of not dropping the tunnel (as expected by the `client.fail("ping...")` statement later). I haven't bisected to see when this was introduced but I assume this was not present when this test was written.

The test is definitely flaky in the current master. The first time I ran this test it failed, so I ran it on master a few times. It basically failed 2 out of 5 times for me.

This fix pins it to vlan 1. After this, the test passes 5/5 times.
