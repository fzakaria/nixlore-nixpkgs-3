From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NixOS] systemd-networkd-wait-online.service fails with bridge interfaces configured
Date: Thu, 06 Dec 2018 23:57:14 +0000
Message-ID: <30904.c445073924@nixpkgs.nixlore.dev>
In-Reply-To: <30904@nixpkgs.nixlore.dev>
References: <30904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30904#issuecomment-445073924
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@netixx I guess I now understand the whole point of why you wanted to disable IPv6 bits in https://github.com/NixOS/nixpkgs/pull/35841 - for some reason, disabling IPv6 seemed to workaround the problem described here: https://github.com/systemd/systemd/issues/9077

Disabling IPv6 was not an option for me, but I do workaround `systemd-networkd-wait-online.service` taking forever like this:

In my case, bond1 with enslaved eno1 and eno2, then some vlan interfaces on top of bond1:

```nix
systemd.services.systemd-networkd-wait-online.serviceConfig.ExecStart = [
  "" # clear old command
  "${config.systemd.package}/lib/systemd/systemd-networkd-wait-online --ignore eno1 --ignore eno2"
];
```

Let me know if that helps!
