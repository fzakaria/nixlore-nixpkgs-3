From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autojump: new program.autojump.enable flag to automatically load autojump
Date: Sat, 17 Nov 2018 01:44:32 +0000
Message-ID: <47334.c439577344@nixpkgs.nixlore.dev>
In-Reply-To: <47334@nixpkgs.nixlore.dev>
References: <47334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47334#issuecomment-439577344
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer 

> Ideally these things wouldn't need a module at all. What happens when you just put autojump into systemPackages? Don't the bash/zsh hooks pick things up.

I think this might be nicer for some people, but I'd argue that it may be somewhat unintuitive.

If I have the `autojump` package installed system-wide, I wouldn't necessarily want to make my all the users on the system get the autojump hooks run when they login just because they are using bash.  I'd prefer if `autojump` was an opt-in experience.  (For instance, on my own system, I don't want `root` to ever run any autojump code when they run bash.)

Originally, enabling `autojump` was done on Nix with the `autojump-share` script, but that was removed in #40725.  Now, if you want to use `autojump` in bash you need to figure out where the autojump hooks are and source them [directly](https://github.com/NixOS/nixpkgs/pull/40725#issuecomment-433629780).

This "opt-in" style for `autojump` seems to be how other distros (like [Arch](https://wiki.archlinux.org/index.php/Bash#Autojump)) do it as well.

It'd also be great if this PR updated the nixpkgs manual with how to use autojump:

https://nixos.org/nixpkgs/manual/#sec-shell-helpers

-----------------------------------------------------------------

I guess I should add that I am in favor of this current PR. It adds an easy way to get autojump added whenever anyone runs bash: `programs.bash.interactiveShellInit = "source ${pkgs.autojump}/share/autojump/autojump.bash"`.

However, this isn't really an option for people not on NixOS.
