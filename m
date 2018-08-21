From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard: setup interface with systemd-networkd
Date: Tue, 21 Aug 2018 18:01:17 +0000
Message-ID: <45392.c414766698@nixpkgs.nixlore.dev>
In-Reply-To: <45392@nixpkgs.nixlore.dev>
References: <45392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45392#issuecomment-414766698
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK :+1:

On Tue, 21 Aug 2018, 11:42 Jörg Thalheim, <notifications@github.com> wrote:

> *@Mic92* commented on this pull request.
> ------------------------------
>
> In nixos/modules/services/networking/wireguard.nix
> <https://github.com/NixOS/nixpkgs/pull/45392#discussion_r211543052>:
>
> >      nameValuePair "wireguard-${name}"
>        {
>          description = "WireGuard Tunnel - ${name}";
> -        after = [ "network.target" ];
> +        after = [ "sys-subsystem-net-devices-${name}.device" ];
>
> I added exponential backoff for dns resolution, so it will retry failed
> endpoints just like openvpn:
> https://github.com/systemd/systemd/blob/master/src/network/netdev/wireguard.c#L268
>
> It make sense to not wait for dns to avoid leaking traffic.
>
> —
> You are receiving this because your review was requested.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/45392#discussion_r211543052>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAm_dFj8W4i0BSZpFk5Hc6-qBHoqnrfbks5uS9X3gaJpZM4WEUxh>
> .
>
