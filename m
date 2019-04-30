From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway 1.1 and swaybg
Date: Tue, 30 Apr 2019 12:34:43 +0000
Message-ID: <60434.c487934008@nixpkgs.nixlore.dev>
In-Reply-To: <60434@nixpkgs.nixlore.dev>
References: <60434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60434#issuecomment-487934008
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a good question - I haven't looked into it too much yet, as there is no tagged release for `nixpkgs` yet, but I had a quick look at the source code.

The current situation seems to be that `swaybg` is only a run-time dependency (shouldn't be required during the build) and is configurable through `swaybg_command`:
```
*swaybg_command* <command>
	Executes custom background _command_. Default is _swaybg_. Refer to
	*sway-output*(5) for more information.

	It can be disabled by setting the command to a single dash:
	_swaybg\_command -_
```
Since there might be alternatives available and it can also be disabled, I wouldn't consider it a hard requirement (it should be available for the full functionality but Sway should also work without it).

Regarding the implementation of the dependency in `nixpkgs` I currently see at least the following three possibilities (**edit**: extended the list):
1) Add a wrapper for Sway to prefix `$PATH` with `${swaybg}/bin`. This is probably the most common solution for such problems in `nixpkgs` and works on non-NixOS systems, but then we have two wrappers on NixOS (due to the module) and it is difficult to customize (+ would require recompiling Sway).
2) Add `swaybg` to `programs.sway.extraPackages`. Easy to implement and customize but only works on NixOS and will become a problem for existing users that already override the default values (we could print a warning if `swaybg` is not in the list - but that could also become annoying :o).
3) Add `swaybg` always to `environment.systemPackages` if the Sway module is enabled. Easy to implement but only works on NixOS and is difficult to customize.
4) Introduce an additional option, e.g. `programs.sway.bgPackage` (e.g. null or package). Easy to implement and configure and also works when `programs.sway.extraPackages` is overwritten by the user. Drawbacks: We would introduce an additional option (and it raises the question if we should also do this for other dependencies) and it only works on NixOS.

But unfortunately I'm also not sure what the best approach is...
Currently `programs.sway.extraPackages` (maybe with the warning) seems like a good idea, since non-NixOS users already have to install `swaylock swayidle xwayland rxvt_unicode dmenu` on their own (to be honest, I haven't thought about that until now...) and it is easy to implement and customize but I would be interested what others think (there's probably no right or wrong, just different trade-offs).
