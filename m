From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virt-manager: missing schema 'org.gnome.system.proxy'
Date: Fri, 03 Oct 2014 13:32:41 +0000
Message-ID: <4377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4377
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

virt-manager quits abruptly with the message `Settings schema 'org.gnome.system.proxy' is not installed` when doing the following:
1. ssh to a NixOS machine (remember to use X forwarding)
2. Start virt-manager (with the --debug flag)
3. Try to open one of the guest consoles (my VMs uses "spice" display, I don't know if that's important)

Then, virt-manager dies:

```
$ ssh machine1 -X
$ virt-manager --debug
[...]
[Fri, 03 Oct 2014 15:03:47 virt-manager 12481] DEBUG (console:1494) Starting connect process for proto=spice trans=None connhost=127.0.0.1 connuser=None connport=None gaddr=127.0.0.1 gport=5903 gtlsport=None gsocket=None

(virt-manager:12481): GLib-GIO-ERROR **: Settings schema 'org.gnome.system.proxy' is not installed

Trace/breakpoint trap
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4377
