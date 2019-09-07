From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-kernel: HID_BATTERY_STRENGTH=yes
Date: Sat, 07 Sep 2019 19:24:11 +0000
Message-ID: <68149.r285184871@nixpkgs.nixlore.dev>
In-Reply-To: <68149@nixpkgs.nixlore.dev>
References: <68149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68149#pullrequestreview-285184871
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

What I checked:

 * The lower bounds checked for in common-config is 3.10
 * The lower version kernel in nixpkgs is 4.4
 * The option was [introduced in 3.3](https://cateee.net/lkddb/web-lkddb/HID_BATTERY_STRENGTH.html)

So there's no needs AFAIK to gate the option under a condition.

I am currently building 4.4 and a couple other kernels to see if they all build correctly.

```
nix-review pr 68149 -p linux_4_4 -p linux_4_9 -p linux_5_2 -p linux_hardkernel_4_14
```

Will merge if they all build correctly.

* * *

```
nix eval '(with import ./. {}; builtins.map (attr: pkgs."${attr}".version) (builtins.filter (lib.strings.hasPrefix "linux_") (builtins.attrNames pkgs)))'
[ "4.14.141" "4.19.69" "4.4.190" "4.9.190" "5.2.11" "4.19.69" "4.14.120-160" "4.14.120-160" "5.2.11" "5.2.11" "5.2.11" "4.19.55-mptcp_v0.95" "4.14.127-mptcp_v0.94.6" "4.19.55-mptcp_v0.95" "4.14.98-1.20190215" "5.2-rc7" "5.1.2019.08.21" "5.2-rc7" ]
```

Reviewed-by: samueldr <samueldr@users.noreply.github.com>
