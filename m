From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Network Manager vs wpa_supplicant
Date: Mon, 09 Nov 2015 07:00:19 +0000
Message-ID: <10804.c154971201@nixpkgs.nixlore.dev>
In-Reply-To: <10804@nixpkgs.nixlore.dev>
References: <10804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10804#issuecomment-154971201
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the only way I discovered to make `wpa_supplicant` work on boot.
```
systemctl stop network-manager
systemctl stop wpa_supplicant

mkdir /etc/wpa_supplicant

cat >/etc/wpa_supplicant/wpa_supplicant.conf <<EOF
ctrl_interface=/run/wpa_supplicant
ctrl_interface_group=0
update_config=1

network={
    ssid=...
    psk=...
}
EOF

wpa_supplicant -i wlp6s0 -c /etc/wpa_supplicant/wpa_supplicant.conf

wpa_cli -i wlp6s0
```
And it works.

Something in the nixos configuration for the livecd versions need to be tweaked so that wpa_supplicant can be started successfully, because at the moment it doesn't work.
