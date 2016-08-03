From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostapd service, degrated systemd dependencies
Date: Wed, 03 Aug 2016 15:05:35 +0000
Message-ID: <16090.c237264341@nixpkgs.nixlore.dev>
In-Reply-To: <16090@nixpkgs.nixlore.dev>
References: <16090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16090#issuecomment-237264341
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@groxxda 

if i just add the code below it'll work:

```
systemd.services.hostapd.after = [ "sys-subsystem-net-devices-wlp4s0.device" ];
```

i think the device needs to be up in ordert to add it to a bridge.
