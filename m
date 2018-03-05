From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add IP address calculation function
Date: Mon, 05 Mar 2018 07:04:22 +0000
Message-ID: <36299.c370327800@nixpkgs.nixlore.dev>
In-Reply-To: <36299@nixpkgs.nixlore.dev>
References: <36299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36299#issuecomment-370327800
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the values should be saved as integers for IPs and tuple/attrs for CIDRs, this way we have the same representation for IPv4 and IPv6 (addresses are, in the end, numbers). We should probably do something similar to [netaddr](https://github.com/drkjam/netaddr/) or python3 reference implementation in terms of interface.

But where should we put this in the nixpkgs code ? in `lib` ?
