From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Mon, 23 Nov 2020 19:17:27 +0000
Message-ID: <43795.c732370092@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-732370092
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a static GTK app written in C built with meson.

For some more reproducibility, I just checked that this still works, and pushed the following branches:

* `static-haskell-nix` branch `c-static-gtk3-apps` (see [here](https://github.com/nh2/static-haskell-nix/issues/50#issuecomment-732367678)) which has as nixpkgs submodule my branch `gtk3-static`
* nixpkgs branch `gtk3-static-and-rustc` where I also had some WIP rustc changes put on top.

I also made the demo app way cooler, it now has a button that actually does something to show that it can do more than rendering empty windows:

![image](https://user-images.githubusercontent.com/399535/100005079-b4811680-2dc8-11eb-94b3-342c8def44f2.png)

[Exe to try it yourselves](https://github.com/nh2/static-haskell-nix/releases/tag/c-static-gtk3-apps-button-example-2020-11-23).

There's still a lot more to do, e.g. many of my GTK upstream PRs were merged and are probably in 20.09 so I need to rebase on top of that.
