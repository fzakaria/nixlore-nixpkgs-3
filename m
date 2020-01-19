From: "nlvw" <nlvw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMD APU X-related issue
Date: Sun, 19 Jan 2020 03:57:27 +0000
Message-ID: <42788.c575964639@nixpkgs.nixlore.dev>
In-Reply-To: <42788@nixpkgs.nixlore.dev>
References: <42788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42788#issuecomment-575964639
X-GitHub-Login: nlvw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to post here that this is still an issue.  I ran into this on my Lenovo E495 with a AMD Ryzen 7 3700U.

NixOS 19.09 (Fresh Install today 18 Jan 2020)
Kernel Version = 4.19.96 (Default set by the installer generated configs)

I was able to fix this by switching to a 5.x kernel (#69289).  At the time of this writing it was 5.4.12.  I also enabled redistributable firmware as described in #69289 (not sure if this is needed for this specific issue).

`boot.kernelPackages = pkgs.linuxPackages_latest;`
`hardware.enableRedistributableFirmware = true;`
