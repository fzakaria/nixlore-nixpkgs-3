From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion package doesn't work on (non-NixOS) Linuxes
Date: Sun, 05 Aug 2018 15:23:53 +0000
Message-ID: <44434.c410527386@nixpkgs.nixlore.dev>
In-Reply-To: <44434@nixpkgs.nixlore.dev>
References: <44434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44434#issuecomment-410527386
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bash-completion` require you to source `etc/profile.d/bash_completion.sh` in eg. `.bashrc`. It will then look for completion scripts in `$XDG_DATA_DIRS/share/bash-completion/completions/`.

Installing `bash-completion` with the native package manager (it's most likely already installed though) and adding `~/.nix-profile/share` to `XDG_DATA_DIRS` should make things work.

I'm guessing that the installer should really add the profile's `share/` to `XDG_DATA_DIRS` by default (might be a reason why it's not doing it, but I'd suspect it's just an oversight). Automatically sourcing the `bash-completion` setup might be trickier and is probably unnecessary as it's installed by default on most distros.
