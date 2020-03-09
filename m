From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers can depend on arbitrary systemd services
Date: Mon, 09 Mar 2020 06:27:31 +0000
Message-ID: <82102.c596352018@nixpkgs.nixlore.dev>
In-Reply-To: <82102@nixpkgs.nixlore.dev>
References: <82102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82102#issuecomment-596352018
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also found that I need a separation between `requires` and `after`.

If I have too many containers using `dependsOnService`, they all get put into `requires` which attempts to start a service. And this can hit this problem: https://serverfault.com/questions/845471/service-start-request-repeated-too-quickly-refusing-to-start-limit/845473#845473

So I need to instead have another `afterServices` and not just `dependsOnServices`. At this point, one may just separate into `requireServices` and `afterServices`.
