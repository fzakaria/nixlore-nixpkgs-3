From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernel CVE-2014-4699
Date: Wed, 09 Jul 2014 04:01:56 +0000
Message-ID: <3196.c48427719@nixpkgs.nixlore.dev>
In-Reply-To: <3196@nixpkgs.nixlore.dev>
References: <3196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3196#issuecomment-48427719
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I suspected, this exploit can lead to a potential control of kernel pointers/registers which will inevitably lead to a full exploit with almost 100% certainty:

http://www.openwall.com/lists/oss-security/2014/07/08/16
https://pbs.twimg.com/media/BsEKniQCAAA994L.png:large

This same style of exploit/control mechanism was also the focus of [CVE-2012-0217](http://blog.xen.org/index.php/2012/06/13/the-intel-sysret-privilege-escalation/) which allowed breaks from hardware-assisted hypervisors into the controlling host domain. (And I will say factually that CVE-2012-0217 was _not_ theoretical in the slightest - there were private, fully working exploits for this attack that were shown to break into host machines directly from hypervisored virtual machines).

I suggest we fix this immediately by upgrading all relevant kernels on `release-14.04` and `master`.
