From: "theotheroracle" <theotheroracle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libvirt, KVM USB redirection fails
Date: Sat, 22 Jul 2023 20:29:01 +0000
Message-ID: <27199.c1646665968@nixpkgs.nixlore.dev>
In-Reply-To: <27199@nixpkgs.nixlore.dev>
References: <27199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27199#issuecomment-1646665968
X-GitHub-Login: theotheroracle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm still experiencing this issue
![image](https://github.com/NixOS/nixpkgs/assets/20211219/bf11d454-4806-4788-a529-295acee832b0)
i'm using a user-session, if that's the issue, i do this so i can use gnome-boxes

i tried adding the above rules: `SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", MODE="0664", GROUP="wheel"`
from https://github.com/NixOS/nixpkgs/issues/27199#issuecomment-359158833

and i tried adding 
```
SUBSYSTEM=="usb", GROUP="libvirtd", MODE="0660"
SUBSYSTEM=="usb_device", GROUP="libvirtd", MODE="0660"
```
from https://bbs.archlinux.org/viewtopic.php?pid=1628757#p1628757

and i still get the same error
