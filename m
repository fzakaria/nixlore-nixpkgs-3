From: "newskooler" <newskooler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot find `~/.config/nixpkgs/config.nix` by following the documentation in `python.section.md`
Date: Sun, 10 May 2020 17:54:23 +0000
Message-ID: <87094.c626364836@nixpkgs.nixlore.dev>
In-Reply-To: <87094@nixpkgs.nixlore.dev>
References: <87094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87094#issuecomment-626364836
X-GitHub-Login: newskooler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now sure where to write notes, so I will write them here.
From top to bottom:

[Here](https://github.com/NixOS/nixpkgs/blob/a2ea935cd56510af20b7b11325dab2a4d34236e8/doc/languages-frameworks/python.section.md#ad-hoc-temporary-python-environment-with-nix-shell) follow the code, but my python is `3.8.2`. whereas the one I see on the docs is `3.8.1`; naturally I ask the question - why; and whether this kind of version change can happen without me realizing.
This does not need to be explained there on the spot. It can be just noted as expected / unexpected and then referred to later on in a more "advanced" section.

A bit later when introducing `--run`, even though trivial, it will be nice to either not use it or to explain what it does. Small things like this add up and end up confusing to some people. 
Same example a bit later with `foo.py`.

In generally I think it will be nice to mention that the environment is build on a different store path every time, unlike with `venv` where it's in the same place. This is a huge blocker and confusion point. If I use virtual environment, I have static python path to my scripts, whereas with nix, the path changes each time. I feel it's important to address this change and (maybe later) explain how to can be used or at least compare to `venv` in order to showcase something relatable to the new nix user.

The place where you discuss pinning nix packages, I am stuck because I don't know where to get the git commit `d373d80b1207d52621961b16aa4a3438e4f98167`. So I am now blocked. Also when I type `https://github.com/NixOS/nixpkgs/archive/` I get 404 error.
Related to this, it will be nice to mention how does one find the `numpy` package version and if it's possible to use a specific version of it. I have some background `nix` knowledge here, so I now know how to do that, but it's not natural to a python user as one either uses latest or specific the version (in `requirements.txt` fore example). This is also one of the nix rabbit holes which a user can take and go down the road of packaging a `numpy` version, which is fairly complex to a new user and it can be another roadblock.

In the interest of this comment not becoming too long, I am sending it now and will continue in another comment the rest (if you find it useful ofc).
