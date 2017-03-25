From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $PATH is incorrect when running fish in a nix-shell
Date: Sat, 25 Mar 2017 08:41:00 +0000
Message-ID: <18946.c289198336@nixpkgs.nixlore.dev>
In-Reply-To: <18946@nixpkgs.nixlore.dev>
References: <18946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18946#issuecomment-289198336
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rasendubi , are you using fish as a login shell (or do you at least have `programs.fish.enable = true;` set)?

The foreign-env plugin for fish by design simply replaces the values of the environment variables in fish with whatever they were set to in the bash script, if they've changed at all.

What's happening on NixOS is that every fish invocation sources `${config.system.build.setEnvironment}` through `fenv`. The sourced file totally clobbers the PATH (as it should), and foreign-env is faithfully reproducing that clobbering (as it should). Here is the relevant line from that file on my system:

    export PATH="$HOME/.nix-profile/bin:$HOME/.nix-profile/sbin:$HOME/.nix-profile/lib/kde4/libexec:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/sbin:/nix/var/nix/profiles/default/lib/kde4/libexec:/run/current-system/sw/bin:/run/current-system/sw/sbin:/run/current-system/sw/lib/kde4/libexec"

Notice that there are no instances of ‘$PATH’ on the right-hand side there.

I took a look at the module for zsh, and it looks like what we want is likely just to prevent NixOS' /etc/fish/config.fish script from being sourced multiple times by the same shell or its descendants.
