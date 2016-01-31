From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver.displayManager: lightdm as default
Date: Sun, 31 Jan 2016 03:16:50 +0000
Message-ID: <12690.c177370641@nixpkgs.nixlore.dev>
In-Reply-To: <12690@nixpkgs.nixlore.dev>
References: <12690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12690#issuecomment-177370641
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra LightDM itself is "quite" small. On my system the slim full closure is 178M and the lightdm one is 332M (mainly due to perl and python, perl is currently required by nix). 
With `lightdm_gtk_greeter`, it brings the closure size to 571M. It would be nice if there was a slim like lightweight greeter, but AFAIK there is no such project. 
But as we can expect a display manager user to have a DE/WM also set and a few GUI applications installed, the closure size could be a "relatively" small concern (firefox and chromium are both over 700M).

@abbradar It would be nice and I would like to improve the code if possible. Please correct me if wrong, but in case `services.xserver.displayManager` is an `enum` then there can not be sub-options like now so the current sub-options like `services.xserver.displayManager.auto.enable` should be moved to a different namespace, right?

@jagajaga It is nice and I am a slim user. But slim has some issues that make it a bad default choice.
[Arch wiki](https://wiki.archlinux.org/index.php/SLiM) recommend to not use it:

> Warning: The SliM project has been abandoned (the project homepage is down, leaving a github mirror), and is not fully compatible with systemd, including logind sessions. Consider using a different Display manager or Xinitrc.

It work nicely most of the cases, but for example slim auto login and gnome keyring seems to not going well together.
Anyway, you would still be able to use slim by setting `services.xserver.displayManager.slim.enable` to `true`.

@dezgeg Thanks! I will add a note there.
