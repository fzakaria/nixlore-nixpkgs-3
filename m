From: "snoopiedoom" <snoopiedoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running pkexec without a graphical agent fails even with falling back onto pkttyagent - polkit-agent-helper-1: error response to PolicyKit daemon: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: No session for cookie
Date: Thu, 19 Aug 2021 09:37:59 +0000
Message-ID: <18012.c901765465@nixpkgs.nixlore.dev>
In-Reply-To: <18012@nixpkgs.nixlore.dev>
References: <18012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18012#issuecomment-901765465
X-GitHub-Login: snoopiedoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running ubuntu 20.04 LTS headless on rpi4 aarch64, attempting to use `pkexec ls`(using ls for testing, in use it fails authenticating python3 bin) results in, the same happens with pkttyagent open in second ssh terminal:

```
==== AUTHENTICATING FOR org.freedesktop.policykit.exec ===
Authentication is needed to run `/usr/bin/ls' as the super user
Authenticating as: Ubuntu (ubuntu)
Password: 
polkit-agent-helper-1: error response to PolicyKit daemon: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: No session for cookie
==== AUTHENTICATION FAILED ===
Error executing command as another user: Not authorized

This incident has been reported.
```
Trying to run it manually with ` /usr/lib/policykit-1-gnome/polkit-gnome-authentication-agent-1` results in:
```
/usr/lib/policykit-1-gnome/polkit-gnome-authentication-agent-1
Unable to init server: Could not connect: Connection refused

(polkit-gnome-authentication-agent-1:2063): Gtk-WARNING **: 09:14:35.147: cannot open display:
```
Why is it trying to connect to a display, without ever actually being connected to one?
