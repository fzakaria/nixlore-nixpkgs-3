From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Network Manager vs wpa_supplicant
Date: Mon, 09 Nov 2015 06:36:42 +0000
Message-ID: <10804.c154960840@nixpkgs.nixlore.dev>
In-Reply-To: <10804@nixpkgs.nixlore.dev>
References: <10804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10804#issuecomment-154960840
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By disabling, we can't actually remove the `wpa_supplicant` itself as I discovered that network manager relies on wpa_supplicant. That is, when you start the wifi network using network manager, the wpa_supplicant log changes. It's just weird for there to be a "wpa_supplicant" service running. And the docs would have to make it clear that only nmcli works on boot.

I can stop `systemctl stop network-manager`. But I cannot restart `systemctl restart wpa_supplicant`. It just blocks and never finishes.
