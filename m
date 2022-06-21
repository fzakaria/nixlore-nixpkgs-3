From: "st8ed" <st8ed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager: '/usr/libexec/qemu-bridge-helper' is not a suitable bridge helper
Date: Tue, 21 Jun 2022 12:15:50 +0000
Message-ID: <34972.c1161669186@nixpkgs.nixlore.dev>
In-Reply-To: <34972@nixpkgs.nixlore.dev>
References: <34972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34972#issuecomment-1161669186
X-GitHub-Login: st8ed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding lines suggested above **and** manually restarting libvirtd service seems to temporarily fix the issue for me.

```
    virtualisation.libvirtd.qemuVerbatimConfig = ''
      bridge_helper = "${pkgs.qemu}/libexec/qemu-bridge-helper"
    ''
```

However problem arises again after host restart, and a manual restart of libvirtd service is necessary. I use libvirtd running as a user-space daemon (qemu://session). Haven't yet investigated the issue any further.
