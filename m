From: "jameshfisher" <jameshfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Declarative management of user environments and config files
Date: Sat, 15 Feb 2014 16:19:19 +0000
Message-ID: <1750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1750
X-GitHub-Login: jameshfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a user called `james` declared in my `configuration.nix`. What's not clear to me is how I customize those users' environments and config files. For example, can I declare that `james` should have
- some extra package, e.g. `pkgs.git`, installed and available just to him.
- a file `.gitconfig` in his home directory with such-and-such contents in it. (Or, more generally, an arbitrary set of files to be put in the home directory.)

On the second point, I suppose ideally this kind of config should be done by Nix expressions in the same way as global config files are. But there are always going to be custom things that are not covered by the options in `configuration.nix`, so I would expect there to be a lower-level way to declaratively manage those things. Is it currently possible?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1750
