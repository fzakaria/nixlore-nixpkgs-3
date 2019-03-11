From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon not working
Date: Mon, 11 Mar 2019 04:43:34 +0000
Message-ID: <57327.c471402633@nixpkgs.nixlore.dev>
In-Reply-To: <57327@nixpkgs.nixlore.dev>
References: <57327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57327#issuecomment-471402633
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been able to reproduce this everytime in a vm when using pantheon's greeter.
This would be a pretty nasty problem for anyone wanting to switch to using this.

The quickest fix that I could produce was just not using their greeter
```
services.xserver.displayManager.lightdm.greeters.pantheon.enable = false;
```

Or you could do
```
dbus-send --system --type=method_call --print-reply --dest=org.freedesktop.Accounts /org/freedesktop/Accounts/User$UID org.freedesktop.Accounts.User.SetXSession string:pantheon
```

Which will force the default to pantheon.
