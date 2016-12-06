From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.hideProcessInformation prevents systemctl reboot issued by a regular user from working
Date: Tue, 06 Dec 2016 16:39:05 +0000
Message-ID: <20948.c265200192@nixpkgs.nixlore.dev>
In-Reply-To: <20948@nixpkgs.nixlore.dev>
References: <20948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20948#issuecomment-265200192
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also related: with `hideProcessInformation` set, one cannot change screen brightness in GNOME:

```
Dec 06 17:35:32 nixos pkexec[2315]: mikolaj: Error executing command as another user: Not authorized [USER=root] [TTY=unknown] [CWD=/home/mikolaj] [COMMAND=/nix/store/llny1hmxjbjk3j24ws7bnkh4ghrw8qch-gnome-settings-daemon-3.20.1/libexec/gsd-backlight-helper --set-brightness 891]
Dec 06 17:35:32 nixos gnome-settings-daemon.desktop[1452]: Error executing command as another user: Not authorized
Dec 06 17:35:32 nixos gnome-settings-daemon.desktop[1452]: This incident has been reported.
```

*Side note: with this option enabled, changing brightness and rebooting works fine in Xfce.*
