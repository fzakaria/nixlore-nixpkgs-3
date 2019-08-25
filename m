From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues starting gnome-keyring outside MATE or GNOME
Date: Sun, 25 Aug 2019 17:17:46 +0000
Message-ID: <61539.c524647090@nixpkgs.nixlore.dev>
In-Reply-To: <61539@nixpkgs.nixlore.dev>
References: <61539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61539#issuecomment-524647090
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same problem. While trying to use Fractal, I can't start it because it can't store the secrets apparently, see https://github.com/NixOS/nixpkgs/pull/65610#issuecomment-516576109

It seems that gnome-keyring is exclusively used as a dbus service, so I don't expect anything to be running constantly. I also tried running `gnome-keyring-daemon --start -d --components=pkcs11,secrets,ssh` manually, but that doesn't seem to work for Fractal (maybe because it asks via dbus?).

One thing I did figure out however is: I can start the user dbus service: `systemctl --user start dbus` (which is not running by default for some reason?), and when I then start Fractal, I see these messages in `journalctl --user -u dbus -f`:
```
Aug 25 18:54:24 vario dbus-daemon[8631]: [session uid=1000 pid=8631]
  Activating service name='org.freedesktop.secrets' requested by ':1.23' (uid=1000 pid=26688 comm="/nix/store/0kg7vizajzcpzmprk729pn9pxfipnday-fracta")
Aug 25 18:56:24 vario dbus-daemon[8631]: [session uid=1000 pid=8631]
  Failed to activate service 'org.freedesktop.secrets': timed out (service_start_timeout=120000ms)
```

I have no idea how I could further debug this though. Why does it timeout? Are there any logs somewhere? No clue
