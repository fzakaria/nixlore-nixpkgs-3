From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] Replace Network-interfaces.target
Date: Sun, 11 Sep 2016 11:31:19 +0000
Message-ID: <18491.c246175567@nixpkgs.nixlore.dev>
In-Reply-To: <18491@nixpkgs.nixlore.dev>
References: <18491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18491#issuecomment-246175567
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just rebased against current master with the changes from #18319 
Here's a merge conflict that looks relevant:
@fpletz changed `dhcpcd.service` in https://github.com/NixOS/nixpkgs/commit/c58654e2b78e7d3ae97ba96c80ceb3f96236e463 to `Before = network.target` (like [raspberrypi](https://github.com/raspberrypi/dhcpcd5-6.9.4/blob/master/debian/dhcpcd5.dhcpcd.service) does) while I added `After = network.target` (like [coreos](https://github.com/coreos/portage-stable/blob/master/net-misc/dhcpcd/files/dhcpcd.service) [chromiumos](https://chromium.googlesource.com/chromiumos/overlays/chromiumos-overlay/+/master/net-misc/dhcpcd/files/dhcpcd.service) [archlinux](https://aur.archlinux.org/cgit/aur.git/tree/dhcpcd.service?h=dhcpcd-trunk) do).
