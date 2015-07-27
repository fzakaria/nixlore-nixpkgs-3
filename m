From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Steam: use native NixOS libraries instead of Steam Runtime
Date: Mon, 27 Jul 2015 22:55:51 +0000
Message-ID: <8299.c125373502@nixpkgs.nixlore.dev>
In-Reply-To: <8299@nixpkgs.nixlore.dev>
References: <8299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8299#issuecomment-125373502
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still testing this patch. However till now I have found out the following things:
- many older games which did not work with the default steam runtime finally work. Yay!
- stuff that is not working might be easily fixed by adding the desired libraries or workarounds without fiddling around the steam zombie mess (check the commandline output after starting a game)
- `pkgs.xlibs.xrandr` needs to be added to `targetPkgs`; the xrandr binaries are needed by some libraries like like lwjgl
- add `pkgs.xlibs.libXScrnSaver` to `multiPkgs`; this adds libXss which is needed by steam

Finally the steam store browser is not working for me which is a deal breaker for me right now. Steam claims that `libatk-1.0.so.0` is needed for the `steamwebhelper`—however NixOS ships `libatk.so.2` In the best case a simple sym-link might help, in the worst case steam does actually need atk version 1.0. I will investigate this further within the next few days.

I guess that we will see many errors where a simple sym-link will help (many devs link against specific versions of shared libraries). Such changes can easily be made within the `extraBuildCommands` and `extraBuildCommandsMulti` field. I have just noticed that `extraBuildCommandsMulti` is currently being used incorrectly (for the libcurl fix). `extraBuildCommands` will be evaluated on every FHSEnvironment installation while `extraBuildCommandsMulti` will only be evaluated on machines which install both 32 and 64bit libraries. If needed I might add a easier way of doing such fixes since one must always consider that there might or might not be a `/lib32` `/lib64` directory depending on which arch/multi-arch is used.

I do highly encourage a opt-out behavior (turn of the steam runtime and use NixOS libraries by default). All viewable steam scripts (like steam.sh) and not at least the steam-directory layout expose under which circumstances steam was brought to linux. They have built it under a lot of pressure against a certain ubuntu version which was already outdated when it steam launched. Instead of then doing it right they have built a whole net of workarounds and dirty hacks around this first initial version to support newer ubuntu versions, other distributions as well as multi arch support.

Till now everytime I stumbled across a non working steam game it usually referred to library issues. Then I created wrapper programs around the game binaries and copied libraries around to bypass the steam runtime. This patch will make such fixes much easier and accessible to all NixOS users. For a other distribution I would say that a opt-in to this feature would be better, however with mostly devs using NixOS I bet that most issues with missing libraries inferred by this patch will be flattened out rather fast.
