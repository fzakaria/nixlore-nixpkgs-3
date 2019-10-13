From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update to 19.09 breaks nixos-container with openvpn
Date: Sun, 13 Oct 2019 21:01:45 +0000
Message-ID: <71012.c541459474@nixpkgs.nixlore.dev>
In-Reply-To: <71012@nixpkgs.nixlore.dev>
References: <71012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71012#issuecomment-541459474
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I think the problem was not nixos but changed configs / certs on the vpn provider site. After updating those the container worked in the new system.

But if somebody has some similar issues as a workaround I can suggest informing yourself about nix-channel --rollback because (even it's hard to figure out the correct version) it can safe you from regressions introduced inside a channel which happend to me in 19.03 because flexget was unwilling to build and therefor I could not rebuild my system.

But this bug is no bug, and I misdiagnosed it apparently.
