From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running pkexec without a graphical agent fails even with falling back onto pkttyagent - polkit-agent-helper-1: error response to PolicyKit daemon: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: No session for cookie
Date: Sat, 15 May 2021 00:25:20 +0000
Message-ID: <18012.c841570103@nixpkgs.nixlore.dev>
In-Reply-To: <18012@nixpkgs.nixlore.dev>
References: <18012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18012#issuecomment-841570103
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm trying to run hdajackretask to get the internal audio working on my system and before I downgraded back to 17.03 I couldn't even get it to run, now that it's running when I try to apply a configuration and type my password root or otherwise I'm getting this error.

With `hdajackretask`, you should see something like
```
bb010g ~ % nix-shell -p alsaTools psmisc --run 'hdajackretask'

(hdajackretask:4101): Gtk-WARNING **: 17:14:44.355: Could not load a pixbuf from /org/gtk/libgtk/theme/Adwaita/assets/check-symbolic.svg.
This may indicate that pixbuf loaders or the mime database could not be found.
==== AUTHENTICATING FOR org.freedesktop.policykit.exec ====
Authentication is needed to run `/run/user/1000/hda-jack-retask-MQK620/script.sh' as the super user
Authenticating as: bb010g
Password:
```

You can manually execute `sudo /run/user/1000/hda-jack-retask-MQK620/script.sh`, and find logs at `/run/user/1000/hda-jack-retask-MQK620/errors.log` (a sibling file of the script).
