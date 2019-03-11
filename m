From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon not working
Date: Mon, 11 Mar 2019 02:38:13 +0000
Message-ID: <57327.c471385275@nixpkgs.nixlore.dev>
In-Reply-To: <57327@nixpkgs.nixlore.dev>
References: <57327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57327#issuecomment-471385275
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, the `seat0-greeter.log` says we're starting an old session plasma5
https://gist.github.com/aaronduino/9a446ce47d0ba5b6e7024b514c43b649#file-seat0-greeter-log-L26

I think there's a bug in the greeter, and unfortunately we won't be able to fix it because of their recent rewrite on master.

Running the following in a tty
```
dbus-send --system --type=method_call --print-reply --dest=org.freedesktop.Accounts /org/freedesktop/Accounts/User$UID org.freedesktop.Accounts.User.SetXSession string:
```

and then running `sudo systemctl restart display-manager.service` might fix it for you.
