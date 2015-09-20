From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broadcom drivers don't compile with linuxPackages_4_2
Date: Sun, 20 Sep 2015 19:28:28 +0000
Message-ID: <9948.c141823275@nixpkgs.nixlore.dev>
In-Reply-To: <9948@nixpkgs.nixlore.dev>
References: <9948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9948#issuecomment-141823275
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. So, I also have a line like so:

```
[    0.481423] wl: module license 'MIXED/Proprietary' taints kernel.
```

However, I don't see those other two messages. A little googling led me here: https://github.com/coldnew/macbookpro-2015-config

That suggests that there's a driver shipped as part of the kernel which might be usable, depending on your model. Could you run this, please?

```
lspci -nn | grep "Network controller"
```

That should give you the PCI device ID for your network interface. For example, that gives me:

```
03:00.0 Network controller [0280]: Broadcom Corporation BCM4360 802.11ac Wireless Network Adapter [14e4:43a0] (rev 03)
```

Where `14e4:43a0` is the ID.

Let me know what your ID is. If it's listed the following page, we can see if we can skip third-party drivers entirely: https://wireless.wiki.kernel.org/en/users/drivers/brcm80211
