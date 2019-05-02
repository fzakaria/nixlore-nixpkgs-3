From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway 1.1 and swaybg
Date: Thu, 02 May 2019 17:24:07 +0000
Message-ID: <60434.c488758941@nixpkgs.nixlore.dev>
In-Reply-To: <60434@nixpkgs.nixlore.dev>
References: <60434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60434#issuecomment-488758941
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Combining 1+4 gets us closer to ideal, right? Introduce an option, and use a wrapper in the package. Should work out of the box, even without NixOS. Any reason not to do that?

Not sure if it would be much better. If we implement `bgPackage` via the wrapper (vs. `environment.systemPackages`) NixOS users have to recompile Sway if they change it and the only advantage on NixOS is that `programs.sway.bgPackage` is easier to discover (vs. overriding the Sway derivation). Or am I missing something?

> Would it still be possible to override the option on non nixos with 1+4?

Yes, by overriding the derivation for Sway, but that would also require recompiling Sway (or if we suffix $PATH (instead of prefixing it) users could manually install another `swaybg` package that would be preferred). Or they could set `swaybg_command` to use another command.

Compiling Sway doesn't take very long but it's probably still undesirable.
(But again, since we already use option 2 for `swaylock swayidle xwayland rxvt_unicode dmenu` (`dmenu` and `rxvt_unicode` are also required by the default configuration) that actually seems like a good idea. At least if there wouldn't be the problem for existing users that override `programs.sway.extraPackages`.)
