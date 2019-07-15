From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager-l2tp: 1.2.10 -> 1.2.12
Date: Mon, 15 Jul 2019 23:24:22 +0000
Message-ID: <64835.c511605605@nixpkgs.nixlore.dev>
In-Reply-To: <64835@nixpkgs.nixlore.dev>
References: <64835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64835#issuecomment-511605605
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for the backport, some things that maybe are problematic

> Force ikev2=never for Libreswan
ikev2=permit was the implicit default setting, which tries to detect a "bid down" attack from IKEv2 to IKEv1 and can have an impact on the default proposals.

> Use same IP secrets file for all L2TP connections,
/etc/ipsec.d/ipsec.nm-l2tp.secrets is now used instead of /etc/ipsec.d/nm-l2tp-ipsec-UUID.secrets, where UUID was the UUID of the VPN connection.

> Generated config file changes, following config files :
>
>   /var/run/nm-l2tp-xl2tpd-UUID.conf
>    /var/run/nm-l2tp-xl2tpd-control-UUID
>    /var/run/nm-l2tp-xl2tpd-UUID.pid
>    /var/run/nm-l2tp-ppp-options-UUID
>    are now:
>    /var/run/nm-l2tp-UUID/xl2tpd.conf
>    /var/run/nm-l2tp-UUID/xl2tpd-control
>    /var/run/nm-l2tp-UUID/xl2tpd-.pid
>    /var/run/nm-l2tp-UUID/ppp-options

Seems like Fedora (29) hasn't had an issue with the update
* https://src.fedoraproject.org/rpms/NetworkManager-l2tp/c/2a3b5544b4189a2cb190ebbdb60142f43eafa8e8?branch=f29
