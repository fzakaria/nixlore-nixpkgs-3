From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard module issue / upgrade 18.09 -> 19.03
Date: Sat, 30 Apr 2022 17:06:53 +0000
Message-ID: <56040.c1114021031@nixpkgs.nixlore.dev>
In-Reply-To: <56040@nixpkgs.nixlore.dev>
References: <56040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56040#issuecomment-1114021031
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if something is not found in /run/booted-system then it should look in /run/current-system so maybe thats not working

Indeed, my wording on the previous comment is incorrect. Although modprobe should be looking at both `/run/booted-system` and `/run/current-system`, my guess (I don't know how kmod works) is that it "crashes" when not finding the modules on the first path.
