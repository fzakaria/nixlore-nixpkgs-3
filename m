From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix kernel oops on boot due to bug in i2c driver.
Date: Thu, 25 Apr 2019 21:39:18 +0000
Message-ID: <60172.c486847578@nixpkgs.nixlore.dev>
In-Reply-To: <60172@nixpkgs.nixlore.dev>
References: <60172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60172#issuecomment-486847578
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, I sure hope that defining `kernelPatches` this way doesn't accidentally result in any other patches being ignored.

Indeed this is the problem with this change, so it should not be merged as-is, seems like one needs to add together kernelPatches manually. I see that from comparing drvs using nix-diff.
