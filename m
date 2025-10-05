From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: accountsservice .face icons/avatars do not work out of the box on NixOS
Date: Sun, 05 Oct 2025 17:27:59 +0000
Message-ID: <73976.c3369202207@nixpkgs.nixlore.dev>
In-Reply-To: <73976@nixpkgs.nixlore.dev>
References: <73976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73976#issuecomment-3369202207
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> dbus-send --system --dest=org.freedesktop.Accounts --type=method_call --print-reply=literal /org/freedesktop/Accounts/User1000 org.freedesktop.Accounts.User.SetIconFile string:'/home/worldofpeace/.face'
> ```

This helped me to make my profile image show up during the initial login. I tried to generlize it if the `.face` image is located in the home folder:
```
dbus-send --system --dest=org.freedesktop.Accounts --type=method_call --print-reply=literal /org/freedesktop/Accounts/User$(id -u) org.freedesktop.Accounts.User.SetIconFile string:$HOME/.face
```
