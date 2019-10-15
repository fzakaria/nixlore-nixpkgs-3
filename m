From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-networkd: Generated network configuration breaks resolved DBus API
Date: Tue, 15 Oct 2019 06:45:49 +0000
Message-ID: <18962.c542064331@nixpkgs.nixlore.dev>
In-Reply-To: <18962@nixpkgs.nixlore.dev>
References: <18962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18962#issuecomment-542064331
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With networkd directly, more deliberate matchConfigs can be created. E.g. match based on device driver.
```
systemd.networks."20-usb" = {
  matchConfig.Driver = "<USB modem driver name, from udevadm info>"
  networkConfig.DHCP = true;
};
```
