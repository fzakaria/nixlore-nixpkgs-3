From: "pinkisemils" <pinkisemils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-control-center crashes when connecting to new hidden network.
Date: Wed, 03 Jul 2019 23:36:37 +0000
Message-ID: <64269.c508288404@nixpkgs.nixlore.dev>
In-Reply-To: <64269@nixpkgs.nixlore.dev>
References: <64269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64269#issuecomment-508288404
X-GitHub-Login: pinkisemils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case one needs a workaround to connect to a new hidden network, you can use `nmcli`
```bash
 nmcli connection add type wifi ssid $SSID ifname $IF-NAME wifi-sec.psk $PASSWORD wifi-sec.key-mgmt wpa-psk
```
Works fine for most common networks. Consult the manpages for `nm-settings` and `nmcli` for more advanced setups. NetworkManager might not connect to the new network _immediately_, but in this case, you can use the _Connect to Hidden Network_ dialog just fine if you select an existing connection profile.
