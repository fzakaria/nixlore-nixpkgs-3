From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: copy systemd-binfmt.service in
Date: Tue, 22 Dec 2015 15:26:17 +0000
Message-ID: <11860.c166646165@nixpkgs.nixlore.dev>
In-Reply-To: <11860@nixpkgs.nixlore.dev>
References: <11860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11860#issuecomment-166646165
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, `units/systemd-binfmt.service.in` in systemd has:

```
After=proc-sys-fs-binfmt_misc.automount
```

and the Makefile installs proc-sys-fs-binfmt_misc.automount as a dependency of `sysinit.target`. So it should work, except that we don't restart `sysinit.target` in switch-to-configuration, so it may require a reboot. I guess we could add a line like

```
systemd.services.systemd-binfmt.wants = [ "proc-sys-fs-binfmt_misc.automount" ];
```
