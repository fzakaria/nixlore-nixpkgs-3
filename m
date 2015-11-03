From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Network Manager vs wpa_supplicant
Date: Tue, 03 Nov 2015 14:59:07 +0000
Message-ID: <10804.c153380173@nixpkgs.nixlore.dev>
In-Reply-To: <10804@nixpkgs.nixlore.dev>
References: <10804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10804#issuecomment-153380173
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

your supposed to append the output of wpa_passphrase to /etc/wpa_supplicant.conf and then let systemd start wpa_supplicant on that file

i'm not sure what will happen if you try to run 2 instances at once, and the network units in systemd may fight you if you try to bring the network up with the wpa_supplicant service off

i had no issues at all when i just stole the wpa_supplicant.conf from an old system and flipped it on in configuration.nix
