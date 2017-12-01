From: "joelthompson" <joelthompson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-image: use NTP provided by the hypervisor
Date: Fri, 01 Dec 2017 03:43:49 +0000
Message-ID: <32188.c348393553@nixpkgs.nixlore.dev>
In-Reply-To: <32188@nixpkgs.nixlore.dev>
References: <32188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32188#issuecomment-348393553
X-GitHub-Login: joelthompson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I just list the standard pool addresses after the 169.254 address, will it just fall back to those if the first is unreachable?

It'll try to reach out to all servers listed regardless and use info from all reachable servers to pick the best time. Worst case, it would add noise to servers that can't reach one or the other time source.
