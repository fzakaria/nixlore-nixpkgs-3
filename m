From: "Emm" <Emm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Connman systemd unit is incorrect
Date: Mon, 02 Nov 2015 21:27:46 +0000
Message-ID: <10314.c153162668@nixpkgs.nixlore.dev>
In-Reply-To: <10314@nixpkgs.nixlore.dev>
References: <10314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10314#issuecomment-153162668
X-GitHub-Login: Emm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly enough, I don't think it's a race condition between connman and wpa_supplicant...

What I have observed is that (previously), it took some time for /sys/class/net/wlan0 to appear. From what I can deduce of the script run before wpa_supplicant, nixos feeds the content of /sys/class/net to wpa_supplicant, which is bound to be a problem if it's not yet populated.

I wrote "previously", because after upgrading today, the kernel complains about a missing iwlwifi-6000-4.ucode file, and I need to reload the iwlwifi module and restart wpa_supplicant in order to get wifi (this is not progress :( ).
