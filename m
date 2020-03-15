From: "claudiiii" <claudiiii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Next-Browser fails to start with a valid D-BUS address set
Date: Sun, 15 Mar 2020 19:06:19 +0000
Message-ID: <82631.c599251076@nixpkgs.nixlore.dev>
In-Reply-To: <82631@nixpkgs.nixlore.dev>
References: <82631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82631#issuecomment-599251076
X-GitHub-Login: claudiiii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, interestingly I don't have that problem on 19.09.
Also the diff of the GitHub release and the version on quicklisp of cl-pprce shows no differences between the files.

  Output
```
> echo $DBUS_SESSION_BUS_ADDRESS
unix:abstract=/tmp/dbus-RjRMIMARUB,guid=b3c51fa51b70c2eee05af5925e6b8ba1

> next
Loading configuration from #P"/home/yg/.config/next/init.lisp"...
 <INFO> [19:50:46] next remote.lisp (initialize-instance :after remote-interface) -
  D-Bus addresses: (#<Unix socket address: @"/tmp/dbus-RjRMIMARUB">)
 <INFO> [19:50:46] next remote.lisp (initialize-instance :after remote-interface) -
  Bus connection name: :1.2240
 <INFO> [19:50:46] next port.lisp (run-program port) -
  Current directory: /home/yg/mnt/
 <INFO> [19:50:46] next port.lisp (run-program port) -
  Platform port path: /nix/store/r7p12sddm2phjjvknq7akx89302343ny-next-gtk-webkit-1.5.0/bin/next-gtk-webkit
 <INFO> [19:50:46] next port.lisp (run-program port) -
  Platform port arguments: NIL
 <INFO> [19:50:46] next port.lisp (run-program port) -
  Platform port log file: /home/yg/.local/share/next/next-gtk-webkit.log
 <WARN> [19:50:47] next remote.lisp (current-buffer) -
  No active window, picking last active buffer.
 <INFO> [19:50:55] next minibuffer.lisp (echo form-fun-6) -
  "→ https://github.com/atlas-engineer/next"
```
