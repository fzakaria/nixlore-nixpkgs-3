From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to define the broadcast address for statically configured interfaces
Date: Sun, 28 Jan 2018 12:53:33 +0000
Message-ID: <34026.c361060798@nixpkgs.nixlore.dev>
In-Reply-To: <34026@nixpkgs.nixlore.dev>
References: <34026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34026#issuecomment-361060798
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb, tbh, I have a weird network printer that is connected to a software NixOS router, as are other machines, e.g. my notebook. The printer always has the same IP (configured statically via dhcpd running on that NixOS router).

So when the broadcast is at `0.0.0.0`, that printer will never respond to pings, and its entry in the ARP table (after running `arp` in a terminal) is always incomplete:

```
$ arp
Address                  HWtype  HWaddress           Flags Mask            Iface
[…]
10.77.4.5                        (incomplete)                              wlp8s0
[…]
```

When the broadcast is at a correct 10.77.4.255, it does respond.

Other machines seem to work fine with both 10.77.4.255 and 0.0.0.0, so, as more advanced ones, they might be compensating for this misconfiguration somehow.

I dunno really. But since broadcast is settable in the kernel, I think it should also be easily settable via configuration.nix for a static interface config, if one so desires.
