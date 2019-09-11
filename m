From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Network problems after resume from Suspend to ram
Date: Wed, 11 Sep 2019 10:49:49 +0000
Message-ID: <66268.c530327837@nixpkgs.nixlore.dev>
In-Reply-To: <66268@nixpkgs.nixlore.dev>
References: <66268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66268#issuecomment-530327837
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So about the workarounds that work:
1. suspend+resume (even without removing the device from the docking station)
2.  first remove e1000e module than remove the device from the dockingstation third reattach it to the dockingstation and last modprobe e1000e that brings it back. 
Removing from docking station alone or rmmod/modprobe alone does not work, only if I do both in that order works.

Also I added that option to modprobe.conf:
> options e1000e SmartPowerDownEnable=1

which did not help.
