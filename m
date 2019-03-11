From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon not working
Date: Mon, 11 Mar 2019 21:50:36 +0000
Message-ID: <57327.c471747506@nixpkgs.nixlore.dev>
In-Reply-To: <57327@nixpkgs.nixlore.dev>
References: <57327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57327#issuecomment-471747506
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just a heads up: on my machine, I don't have a .dmrc in my home directory.
> I even tried removing .gtk* and that didn't work either.

Seems that the problem with the `.dmrc` is just another one that came out of the fountain of issues :smile:

And one that could be most easily be produced.

@aaronduino Are you on IRC/Freenode or Matrix?
I could be more help to you there, where passing around logs like this might not
produce results in a timely matter for the both of us.

---
##### Notice to maintainers

Completely unrelated to this, but I caught it from the latest lightdm-gtk-greeter logs.

we should probably add these flags to `lightdm-gtk-greeter`
```
--disable-indicator-services-command
--disable-at-spi-command
```

or instead of `--disable-at-spi-command`
```
 --enable-at-spi-command=${at-spi2-core}/libexec/at-spi-bus-launcher  --launch-immediately
```

But that would change the current behavior to actually starting it, and maybe it shouldn't.
