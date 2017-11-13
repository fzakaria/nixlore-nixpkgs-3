From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A GNOME Shell extension breaks GNOME Shell
Date: Mon, 13 Nov 2017 16:53:46 +0000
Message-ID: <30022.c343983122@nixpkgs.nixlore.dev>
In-Reply-To: <30022@nixpkgs.nixlore.dev>
References: <30022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30022#issuecomment-343983122
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*About this second (possibly unrelated) issue with `automatic-timezone`*. 

I tried resetting `/org/gnome/desktop/datetime/automatic-timezone` once several days ago with dconf GUI, and i believe it didn't help (?...), but today i tried again from command line, and it helped. Then i tried enabling and resetting `automatic-timezone` from both CLI and GUI dconf, and both had the same effect.

So, i could reproduce the issue in my main account: if i execute
```shell
dconf write /org/gnome/desktop/datetime/automatic-timezone true
```
and the internet is connected, i am kicked out to the login prompt.  To fix this, it suffices to execute
```shell
dconf reset /org/gnome/desktop/datetime/automatic-timezone
```

*However, i could not reproduce this in a fresh account*, so i cannot report this as a separate issue yet.
