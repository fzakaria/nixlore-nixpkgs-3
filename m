From: "M-Gregoire" <M-Gregoire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS: regular problems again (unknown/captive APs)
Date: Sun, 14 Feb 2021 16:31:14 +0000
Message-ID: <63754.c778802042@nixpkgs.nixlore.dev>
In-Reply-To: <63754@nixpkgs.nixlore.dev>
References: <63754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63754#issuecomment-778802042
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue, neither Firefox, Thunderbird or any application can do DNS resolution upon startup (but https://1.1.1.1 can be accessed).

`dig` successfully resolves any DNS and restarting Firefox (or any other app) is enough to make DNS works, which means I have to manually restart every application that need internet upon startup, which is quite cumbersome.

I use:
```
  networking.useNetworkd = true;
  networking.dhcpcd.enable = false;
  networking.useDHCP = false;

  services.resolved.enable = true;
  services.resolved.dnssec="false";
  networking.resolvconf.dnsExtensionMechanism = false;
```

But the content of `/etc/resolv.conf` is still:
```
nameserver 127.0.0.53
options edns0 trust-ad
```

I wasn't able to find out where `edns0` comes from, even with `dnsExtensionMechanism` to `false.

Disabling automatic did not work and isn't really an option as I use different DNS settings depending on the network I'm on.

Any help would be greatly appreciated.
