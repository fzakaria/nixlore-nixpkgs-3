From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitolite: customize .gitolite.rc declaratively
Date: Wed, 13 Sep 2017 20:07:38 +0000
Message-ID: <29295.c329282018@nixpkgs.nixlore.dev>
In-Reply-To: <29295@nixpkgs.nixlore.dev>
References: <29295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29295#issuecomment-329282018
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can make a gitolite.rc file in the Nix store like this:

So, `runCommand` generates the filename for the script output, passes this filename as `$out` (shell variable) to the script, and then places the resulting file to the Nix store and finally returns the path of the saved file? Is this correct?

Also, what makes it possible to create `gitolite-home` in your example and not care about it afterwards? Is this script run in some kind of temporary directory that gets wiped once it's completed?

> If gitolite works with .gitolite.rc being a symlink to this nix store file, I think that's preferable. It gives a much stronger signal that the file is managed declaratively.

I assume it does. At least, gitolite's documentation mentions this as a possible approach (see below).

> Thoughts?

This looks good to me. I don't think the script should abort if a "legacy" `.gitolite.rc` is found; a warning message would be better. Speaking of which, does systemd have some kind of special commands for the services to issue warnings?

Also, users may have valid reasons **not** to manage `.gitolite.rc` via NixOS configuration. For example, they may symlink it to a file inside the `gitolite-admin` repository, to manage the configuration via git. gitolite documentation describes this setup, although it isn't recommended. For such users, I would add an additional option, something like `manageGitoliteRc` with a default of `true`, which would give a choice to leave the file alone and not issue warnings.
