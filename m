From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DHCP fails on latest 17.09-small
Date: Sat, 14 Oct 2017 09:06:27 +0000
Message-ID: <30395.c336621878@nixpkgs.nixlore.dev>
In-Reply-To: <30395@nixpkgs.nixlore.dev>
References: <30395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30395#issuecomment-336621878
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Amarandus regarding the name change see release notes: https://nixos.org/nixos/manual/release-notes.html#sec-release-17.09-incompatibilities 

I can confirm the issue. Just ran into it after upgrading from 17.03 to 17.09.
I replaced the interface in my config (enp0s3 to ens3), switched config and rebooted. After the reboot dhcpcd.service is not started. My static IPv6 configuration on the interface is working fine. If i start dhcpcd.service manually the IPv4 on the interface is configured as expected.

Edit: After re-reading the issue again it might not be the same as on my system dhcpcd.service is not failing but not starting at all.
