From: "keithy" <keithy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Containers with private networking + host's NAT enabled does not have external connectivity
Date: Thu, 24 Feb 2022 03:03:31 +0000
Message-ID: <72580.c1049447654@nixpkgs.nixlore.dev>
In-Reply-To: <72580@nixpkgs.nixlore.dev>
References: <72580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72580#issuecomment-1049447654
X-GitHub-Login: keithy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#161610
I may have run into a similar issue.
A wired connection (enp0s10) works well until a wireless connection managed by wpa_supplicant (wlp3s0) is added.
Firstly the wireless seems to automatically get priority, which would be usable except that outward connections are blocked by the firewall on that interface.
Disabling the firewall works.
Eventually discovered that ```  networking.firewall.checkReversePath = false;``` also provides a work around.

After many hours
