From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-networkd: add configuration for XFRM interfaces
Date: Tue, 21 Jan 2020 17:18:43 +0000
Message-ID: <77665.rc369135090@nixpkgs.nixlore.dev>
In-Reply-To: <77665.patch.9974bb16b098@nixpkgs.nixlore.dev>
References: <77665@nixpkgs.nixlore.dev> <77665.patch.9974bb16b098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77665#discussion_r369135090
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -172,6 +172,14 @@ let
>      (assertValueOneOf "AllSlavesActive" boolValues)
>    ];
>  
> +  checkXfrm = checkUnitConfig "Xfrm" [
> +    (assertOnlyFields [
> +      "InterfaceId" "Independent"

This looks okay according to the man pages usage of the Xfrm section:

```
[XFRM] SECTION OPTIONS
       The "[Xfrm]" section accepts the following keys:

       InterfaceId=
           Sets the ID/key of the xfrm interface which needs to be associated with a SA/policy. Can be decimal or hexadecimal, valid range is 0-0xffffffff,
           defaults to 0.

       Independent=
           Takes a boolean. If set to "no", the xfrm interface should have an underlying device which can be used for hardware offloading. Defaults to
           "no". See systemd.network(5) for how to configure the underlying device.

       For more detail information see Virtual xfrm interfaces[16]
```

This does not look complete when looking at the examples:

```      Example 17. /etc/systemd/network/27-xfrm.netdev

           [Xfrm]
           Name=xfrm0
           Kind=xfrm

           [Xfrm]
           Independent=yes
```

I guess that first `[Xfrm]` there should have have been `[NetDev]` then everything checks out.

I filed an upstream PR: https://github.com/systemd/systemd/pull/14630
