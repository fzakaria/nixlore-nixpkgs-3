From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx service doesn't start on reboot
Date: Mon, 19 Jan 2015 15:45:39 +0000
Message-ID: <5832.c70514344@nixpkgs.nixlore.dev>
In-Reply-To: <5832@nixpkgs.nixlore.dev>
References: <5832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5832#issuecomment-70514344
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until we have proper dependency for networking I think a Restart on-failure with 1sec delay shouldn't hurt anyone, yes.
network.target etc. should never block on interfaces being up or not. The network.target is meant to say that the networking stack has started.

For checking whether interfaces are up there's a need for a complete different dependency, which is `NetworkManager-online` or `networkd-online`. And this won't block the boot.
