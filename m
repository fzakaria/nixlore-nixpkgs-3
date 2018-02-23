From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch produces warnings about systemd-udev-settle service
Date: Fri, 23 Feb 2018 11:29:49 +0000
Message-ID: <21954.c367984759@nixpkgs.nixlore.dev>
In-Reply-To: <21954@nixpkgs.nixlore.dev>
References: <21954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21954#issuecomment-367984759
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there was a typo:
**UPDATE 2**: One also need to make it a list to override!

```diff
- systemd.service.systemd-udev-settle.serviceConfig.ExecStart = "${pkgs.coreutils}/bin/true";
+ systemd.services.systemd-udev-settle.serviceConfig.ExecStart = ["" "${pkgs.coreutils}/bin/true"];
```
