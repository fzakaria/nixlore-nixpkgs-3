From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: accountsservice .face icons/avatars do not work out of the box on NixOS
Date: Sun, 24 Nov 2019 09:55:06 +0000
Message-ID: <73976.c557873535@nixpkgs.nixlore.dev>
In-Reply-To: <73976@nixpkgs.nixlore.dev>
References: <73976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73976#issuecomment-557873535
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why this uses `~/.face` as the default. And this will actually be the case with `permission denied` for every display-manager that uses accountsservice for this (they all run as a separate user). If you do the dbus method call for example,
```
dbus-send --system --dest=org.freedesktop.Accounts --type=method_call --print-reply=literal /org/freedesktop/Accounts/User1000 org.freedesktop.Accounts.User.SetIconFile string:'/home/worldofpeace/.face'
```

it internally creates a copy just for accountsservice at `/var/lib/AccountsService/icons/worldofpeace`, and `IconFile` property now has this value.
