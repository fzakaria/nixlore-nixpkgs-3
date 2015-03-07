From: "blueyed" <blueyed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox: Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",
Date: Sat, 07 Mar 2015 17:16:49 +0000
Message-ID: <6698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6698
X-GitHub-Login: blueyed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to use Firefox in a non-NixOS environment (`Ubuntu 14.04.2 LTS`), but it fails to locate the murrine theme engine.

From strace:

```
open("/home/user/.gtkrc-2.0", O_RDONLY) = 6
open("/usr/share/themes/Ambiance/gtk-2.0/gtkrc", O_RDONLY) = 7

(firefox:15975): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",
```

`~/.gtkrc-2.0` contains:

> include "/usr/share/themes/Ambiance/gtk-2.0/gtkrc"

And this one is based on the murrine engine.

I have installed `gtk-engine-murrine-0.98.2`, which does not make a difference.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6698
