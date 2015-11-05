From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Network Manager vs wpa_supplicant
Date: Thu, 05 Nov 2015 08:21:42 +0000
Message-ID: <10804.c153985062@nixpkgs.nixlore.dev>
In-Reply-To: <10804@nixpkgs.nixlore.dev>
References: <10804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10804#issuecomment-153985062
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ianweatherhogg No characters that can expand shell just `#`. And that's already put in double quotes. I checked the successful wpa_cli association in Ubuntu and compared it's PSK and it's the same.

Are you sure you followed the same path? You need to get the 15.09 LiveCD and boot from the CD/USB, and try using `wpa_cli` immediately without any other changes. My OP shows what `systemctl status wpa_supplicant.service` returns, and it appears that it's stuck on starting.

Since it successfully connected in Ubuntu using wpa_cli, no rfkill issues, and no interface issues. I don't understand what p2p-dev-wlp6s0 (it seems to get detected) is all about, but I'm not using that, I always select wlp6s0.

Please note that I'm not talking about a fully installed NixOS instance and having everything installed and manipulable. I'm just talking about the user-experience of LiveCD usage. And it meets this wifi problem at boot, which is not good when people are following guides on the internet talking about wpa_supplicant.

My opinion is that if wpa_supplicant is something that's supposed to be running upon boot in an unmodified LiveCD instance, then if the user types in `wpa_cli` it should automatically connect to the daemon with no problems. Preferably auto-selecting the correct interface. (Mine in Ubuntu selected `p2p-dev-wlp6s0` even when such an interface did not exist).
