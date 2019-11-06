From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test GDM in gnome3-xorg test
Date: Wed, 06 Nov 2019 21:01:57 +0000
Message-ID: <66443.c550498727@nixpkgs.nixlore.dev>
In-Reply-To: <66443@nixpkgs.nixlore.dev>
References: <66443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66443#issuecomment-550498727
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could add something like
```
setXSession = session: "${gdbus} call --system -d org.freedesktop.Accounts -o /org/freedesktop/Accounts/User1000 -m org.freedesktop.Accounts.User.SetXSession ${session}";

services.xserver.displayManager.job.preStart = setXSession "gnome-flashback-${wmName}";
```

for the flashback tests and probably rewrite the `gnome3-xorg` one. But I'm not sure if it's worth it just yet if there's development happening on the python testing driver.
(this would be some functionality I'd want within it...)
