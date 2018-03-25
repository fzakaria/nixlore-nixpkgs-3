From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: create virtual ip
Date: Sun, 25 Mar 2018 16:13:57 +0000
Message-ID: <10909.c375982216@nixpkgs.nixlore.dev>
In-Reply-To: <10909@nixpkgs.nixlore.dev>
References: <10909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10909#issuecomment-375982216
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To create a virtual IP or Interface alias (as the debian wiki called it), you can just specify multiple IPs like this:
```
    interfaces = {
      ens3.ip4 = [
        { address = "192.168.0.2"; prefixLength = 24; }
        { address = "192.168.0.3"; prefixLength = 24; }
      ];
      ens3.ip6 = [
        { address = "2a01:03f8:0c17:5c0e::1"; prefixLength = 64; }
        { address = "2a01:03f8:0c17:5c0e::2"; prefixLength = 64; }
        { address = "2a01:03f8:0c17:5c0e::3"; prefixLength = 64; }
        { address = "2a01:03f8:0c17:5c0e::4"; prefixLength = 64; }
        { address = "2a01:03f8:0c17:5c0e::15"; prefixLength = 64; }
      ];
    };
```
The `networking.interfaces.<name?>.ip4` option describes this now clearly:

>List of IPv4 addresses that will be statically assigned to the interface.

So this issue can get closed now :)
