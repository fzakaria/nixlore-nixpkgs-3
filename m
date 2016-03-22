From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: network-manager: uses hardcoded path to ping
Date: Tue, 22 Mar 2016 18:47:04 +0000
Message-ID: <14103.c199958842@nixpkgs.nixlore.dev>
In-Reply-To: <14103@nixpkgs.nixlore.dev>
References: <14103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14103#issuecomment-199958842
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that we can apply a patch in this particular case at least because:
1. NetworkManager is a system service, usually provided by the distribution. It's difficult to integrate services built with Nix into another system (you would need to somehow add all needed systemd, dbus and whatever services to your system or even do things some another way if your distro is non-systemd etc etc)
2. `/usr/sbin/ping` is as arbitrary path as `/var/setuid-wrappers/ping`. Yes, it's more standard, but the main problem is that it is hardcoded in the first place. While it's like this, at least we can make it work on NixOS as our primary Linux target.
