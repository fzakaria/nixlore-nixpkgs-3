From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch produces warnings about systemd-udev-settle service
Date: Wed, 15 Nov 2017 17:09:26 +0000
Message-ID: <21954.c344660936@nixpkgs.nixlore.dev>
In-Reply-To: <21954@nixpkgs.nixlore.dev>
References: <21954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21954#issuecomment-344660936
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My workaround is to use:

```
systemd.service.systemd-udev-settle.serviceConfig.ExecStart = "${pkgs.coreutils}/bin/true";
```
