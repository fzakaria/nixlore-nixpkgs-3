From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard - waiting for DNS before trying to start the interface
Date: Mon, 16 Oct 2017 12:20:02 +0000
Message-ID: <30459.c336869682@nixpkgs.nixlore.dev>
In-Reply-To: <30459@nixpkgs.nixlore.dev>
References: <30459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30459#issuecomment-336869682
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  In my systemd-networkd pull request 

Any plans to finish that soon?

Funny enough I changed the resolv algorithm a bit last night, actually:

https://git.zx2c4.com/WireGuard/commit/?id=76a9bb3898fa7ce8574a32d587014ae91ab34703

This is based on the discussion here:

https://sourceware.org/glibc/wiki/NameResolver

> From the perspective of the application that calls getaddrinfo() it perhaps doesn't matter that much since EAI_FAIL, EAI_NONAME and EAI_NODATA are all permanent failure codes and the causes are all permanent failures in the sense that there is no point in retrying later.

However, it appears that @sjau is receiving EAI_NONAME, which means the above patch won't help. Why is @sjau receiving a _permanent error_ at this stage? @sjau - could you describe in depth your DNS configuration?
