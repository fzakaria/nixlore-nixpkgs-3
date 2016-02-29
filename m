From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.mysql.package needs to be set, but does not appear in man configuration.nix
Date: Mon, 29 Feb 2016 21:49:33 +0000
Message-ID: <10917.c190411928@nixpkgs.nixlore.dev>
In-Reply-To: <10917@nixpkgs.nixlore.dev>
References: <10917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10917#issuecomment-190411928
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ocharles It seems to me that the option does exist in nixos options, and does indeed not exist in configuration.nix. This is one of the rare cases where you must provide an option.
See the commit message of 1ce6fff4 for the reason behind the scene.
This is also well explained for postgres (https://nixos.org/nixos/manual/index.html#module-postgresql).

Note that there is information about this in https://nixos.org/nixos/options.html.
So this is not a bug, but you are most welcome to update the documentation of this option or the error message.
You could even add an assert with a more verbose failure in the module.
A pull request with better documentation would be merged very fast!

PS @mucaho: using pkgs.mysql works but may not be reliable.
/cc @shelvy, want to comment on this issue and/or close it ?
