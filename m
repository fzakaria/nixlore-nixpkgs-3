From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager package: Error launching. "Missing or misconfigured D-Bus session bus daemon"
Date: Sat, 02 Nov 2013 10:23:54 +0000
Message-ID: <1119.c27619241@nixpkgs.nixlore.dev>
In-Reply-To: <1119@nixpkgs.nixlore.dev>
References: <1119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1119#issuecomment-27619241
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

virt-manager needs libvirtd running. On NixOS libvirtd is enabled with `virtualization.libvirtd.enable = true;`. I guess missing libvirtd daemon is the reason for you error. Since you're not on NixOS, try to start libvirtd manually and see if it works.

About upgrading to 0.10.x, I made an attempt at that some time ago, you can find info here

http://comments.gmane.org/gmane.linux.distributions.nixos/11376

Maybe you can fix it?
