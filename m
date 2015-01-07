From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Akonadi should include MySQL as BuildInput
Date: Wed, 07 Jan 2015 20:02:37 +0000
Message-ID: <1053.c69082489@nixpkgs.nixlore.dev>
In-Reply-To: <1053@nixpkgs.nixlore.dev>
References: <1053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1053#issuecomment-69082489
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know whether it looks/is mysql-related, ... 

The KDE crash handler cannot tell me anything (no crash output). It appears right after login, plasma is already dead then.

---

Edit: I can use my OS without it, I just have a black screen. But I have hotkeys for bringing up a terminal or for starting applications, so no problem with that. But ... well... I guess this is not supposed to be like it is.

I can also start "KMail", but it gives me:

``` plain
The Email program encountered a fatal error and will terminate now.
The error was:
Unable to obtain agent type ''.
```

and it closes right afterwards.

---

Edit 2: btw, akonadi is currently installed via `nix-env -i akonadi` only. Not in my config, but I had it in the config before, which results in exactly the same problems for me.

---

Edit 3: I can provide a `.xsession-errors` file, if you want. I _could_ also provide the whole VBox image I'm running nixos in, if we cannot find a solution...

---

Edit 4: Running `nix-env -e akonadi` solves the issue, but now I cannot use any program from the "Kontakt" suite, as they require akonadi. Besides, why isn't akonadi packaged as dependency of these, anyways?
