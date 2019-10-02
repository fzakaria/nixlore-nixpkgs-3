From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reliable and trustworthy mirror for Epson artifacts (and maybe others)
Date: Wed, 02 Oct 2019 10:39:01 +0000
Message-ID: <70155.c537436270@nixpkgs.nixlore.dev>
In-Reply-To: <70155@nixpkgs.nixlore.dev>
References: <70155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70155#issuecomment-537436270
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it in general be worth trying to distinguish between unfree-but-we-may-redistribute and really-unfree?
    -- @wucke13

I think the unfree epson printer drivers are *really-unfree*:

> You may not rent, lease, distribute, lend the Software to third parties or incorporate the Software into a revenue generating product or service.
    -- [§3, SEIKO EPSON CORPORATION SOFTWARE LICENSE AGREEMENT FOR LINUX](https://download.ebz.epson.net/la/linux/inkjet_for_linux.html)

So I fear, we may not cache them at all, even in the nixos pkg cache, may we?

> Is it possible to ensure that the driver is in the webarchive database by accessing it through webarchive? If yes, this would be a tedious yet reliable way of ensuring that the driver is cached somewhere, and can be download afterwards.
    -- @wucke13

However, there is a quite recent snapshot in the webarchive <https://web.archive.org/web/20190921134556/http://download.ebz.epson.net/dsc/op/stable/SRPMS/>.
To my understanding, the simplest way to encourage but not ensure the resilience of nix expressions would be to set up a packaging policy for (epson) printer drivers and maybe other unfree software of looking up and using urls from the webarchive directly in the nix expressions. This should then also be documented in the nixpkgs manual.
