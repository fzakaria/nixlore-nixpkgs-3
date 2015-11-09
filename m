From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Network Manager vs wpa_supplicant
Date: Mon, 09 Nov 2015 06:31:49 +0000
Message-ID: <10804.c154958138@nixpkgs.nixlore.dev>
In-Reply-To: <10804@nixpkgs.nixlore.dev>
References: <10804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10804#issuecomment-154958138
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar that seems like it.

On bootup, `systemctl status` shows both `wpa_supplicant.service` and `network-manager.service`. Check each respective status, the `network-manager` is `active (running)`, whereas `wpa_supplicant` is `activating (start)`.

This is probably evidence that the 2 are conflicting. I reckon that NixOS livecd should default on only one of them. Preferably `Network Manager` as it's more user friendly. Can we disable `wpa_supplicant` on bootup?
