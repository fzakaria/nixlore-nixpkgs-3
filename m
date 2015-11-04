From: "ianweatherhogg" <ianweatherhogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Network Manager vs wpa_supplicant
Date: Wed, 04 Nov 2015 15:08:38 +0000
Message-ID: <10804.c153756185@nixpkgs.nixlore.dev>
In-Reply-To: <10804@nixpkgs.nixlore.dev>
References: <10804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10804#issuecomment-153756185
X-GitHub-Login: ianweatherhogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps the following may be of help?
- Does your password contain any "odd" characters which could be bash expanded?

The exclamation mark tripped me up and I wasn't being authenticated. Ensure that the password is singularly quoted.

I followed the same path as you and had no problem with:
```
wpa_passphrase SSIDname 'crypticpassword' >> /etc/wpa_supplicant.conf
```
and
```
systemctl start wpa_supplicant.service
```
- Have you started`dhcpcd`?
```
systemctl start dhcpcd.service
```
- What is the correct interface?
```
ip link show
```
`p2p-dev-wlp6s0`or`wlp6s0`

If the former then perhaps`-i`switch should be:
```
wpa_supplicant -i p2p-dev-wlp6s0 -c <(wpa_passphrase "TheFishburn" "#startupaus")
```
- Any`rfkill`issues?
```
rfkill list
```
Should highlight any Soft/Hard blocks
```
rfkill unblock all
```
to resolve.
- Self Promotion

I documented my wpa_supplicant WIFI issues [here](https://ianweatherhogg.com/tech/2015-08-03-triple-boot-windows7-nixos-archlinux.html#nixos-wifi-connection), [here](https://ianweatherhogg.com/tech/2015-08-05-creating-systemd-wpa_supplicant-instance.html) and rfkill [here](https://ianweatherhogg.com/tech/2015-08-05-rfkill-connman-enable-wifi.html)
