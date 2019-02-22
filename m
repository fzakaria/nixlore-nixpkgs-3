From: "neirenoir" <neirenoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "src" does not accept option path variables as a parameter
Date: Fri, 22 Feb 2019 02:30:47 +0000
Message-ID: <56023.c466249816@nixpkgs.nixlore.dev>
In-Reply-To: <56023@nixpkgs.nixlore.dev>
References: <56023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56023#issuecomment-466249816
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timor It's not quite the same situation. I will explain my usecase more in depth:
- firejail is a sandboxing program that requires profiles or parameters to apply its sandboxing capabilities accordingly to the program at hand
- While this can all be done via parameters, the best way to do it is by writing profile files, that are pretty much equivalent to the parameters, but without the need of writing several hundred characters long commands
- These profiles are then loaded via `firejail --profile="/path/to/my/profile.profile" some-command`
- When loaded without the `--profile` option, firejail will attempt to find a suitable profile. This is usually /etc/firejail (it obeys the configure prefix, though, so in this case, it would be /nix/store/hash-firejail-version/etc/firejail/), where all the default profile files are saved. There, it tries to match any existing profile file with the passed command name (that would be: if we are executing `firejail firefox`, it would attempt to search for `$prefix/etc/firejail/firefox.profile`).
- However, not all default profiles are suitable. Your specific configuration may need extra or fewer parameters (in my case, I have some files in /media/data, which requires disabling the parameter `private-dev`), or you may need to configure `private-homes`(mounts a given directory as your $HOME directory, ideal for complete isolation), or it may be the case that the default profile doesn't work at all or breaks stuff (like is the case with Steam), thus, a way to modify profiles is required.
- Due to the way NixOS' firejail module (https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/firejail.nix) generates the wrappers for the listed binaries (that is, without a way to configure a `--profile` option), it always attempts to load the default profiles, which means, for example, that wrapped Steam will never ever work.
- Thus, a functional, pure way of defining firejail profiles is needed (specially with how often Firejail profiles tend to break).

Now for the actual issue:
- I'm attempting to rewrite the module to allow user-defined profiles to be loaded.
- The way I want to do it is: the user lists the directory where they have custom profile files in `options.programs.firejail.customProfiles`. This is (hopefully) a directory full of firejail config files, named as `${command}.profile`. This is something probably every firejail user needs.
- I set up `options.programs.firejail.customProfiles` as `firejail-wrapped-binaries`' `src`, to import this user-defined, user-specific path into the store, to be able to build the package correctly.
- I then modified the buildCommand to copy the given `$src` into `$out/etc`, then generate the wrapper scripts accordingly by checking whether `${command}.profile` exists inside `$out/etc`. If it does, generate the wrapper script as `firejail --profile=$out/${command}.profile ${binary}`, rather than just `firejail ${binary}`.
- Upon building, I get that the route specified in `options.programs.firejail.customProfiles` (in my case, /etc/nixos/firejail-profiles/) was not found. This is because the route wasn't copied into the store, probably because the path is an option.
- The same script works if I replace `src = cfg.customProfiles` with anything else, even `src = let path = "/etc/nixos/firejail-profiles"; in path`, so the issue is being caused by the Option, I think. It's what I am using right now, which does the trick, except I have to maintain the whole derivation myself right now.

Declaratively loading user-defined config files into the Nix store without having to make them write their own derivation (or setting up their own webserver) is, I believe, a realistic usecase, which is why I tried to open this issue as generically as possible. I guess The Nix Way of solving this issue would be by writing a DSL for Nix which can generate program-specific config files, but alas, I am far from being Nix virtuoso yet to fork the module that way (although I admit it would be pretty cool).
