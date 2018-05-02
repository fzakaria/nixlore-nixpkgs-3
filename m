From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager: '/usr/libexec/qemu-bridge-helper' is not a suitable bridge helper
Date: Wed, 02 May 2018 20:10:41 +0000
Message-ID: <34972.c386105191@nixpkgs.nixlore.dev>
In-Reply-To: <34972@nixpkgs.nixlore.dev>
References: <34972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34972#issuecomment-386105191
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a

```
    virtualisation.libvirtd.qemuVerbatimConfig = ''
      bridge_helper = "${pkgs.qemu}/libexec/qemu-bridge-helper"
    ''
```

seems to not help at all. The file at `/var/lib/libvirtd/qemu.conf` does get the line in it, but libvirtd itself seems to ignore the configuration entirely and still insists on using `/usr/libexec/qemu-bridge-helper`
