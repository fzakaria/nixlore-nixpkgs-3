From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostapd service, degrated systemd dependencies
Date: Fri, 10 Jun 2016 14:52:29 +0000
Message-ID: <16090.c225204133@nixpkgs.nixlore.dev>
In-Reply-To: <16090@nixpkgs.nixlore.dev>
References: <16090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16090#issuecomment-225204133
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is that the problem is not directly related to `hostapd` but rather by the bridge `br0`.
Would you mind posting how you setup br0 and the output of `systemctl status br0-netdev.service` after the failure?
I'm not sure why `hostapd` has to be started before `br0` and more importantly why the ordering with `sys-subsystem-net-devices-wlp4s0.device` works. This looks random to me :confused:
