From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Concerning warning log related to networking.interfaces.<name?>.tempAddress
Date: Wed, 13 May 2020 07:36:55 +0000
Message-ID: <86764.c627806466@nixpkgs.nixlore.dev>
In-Reply-To: <86764@nixpkgs.nixlore.dev>
References: <86764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86764#issuecomment-627806466
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I didn't notice the interface names.
That message is surely coming from the IPv6 privacy udev rules. To see their content:
```
cat /etc/udev/rules.d/*-ipv6-privacy-extensions.rules
```
The interfaces are not set from NixOS but are coming from the kernel. I'm not sure why you're seeing `eth0` and `eth1`. Maybe the traditional scheme is used first and later the interfaces are converted to the new scheme so the udev rules are fired twice.
