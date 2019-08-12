From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic: 1.6.1 -> unstable-2019-08-13
Date: Mon, 12 Aug 2019 16:32:38 +0000
Message-ID: <66469.c520498485@nixpkgs.nixlore.dev>
In-Reply-To: <66469@nixpkgs.nixlore.dev>
References: <66469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66469#issuecomment-520498485
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice This is what's in the manual
> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23". 

> https://nixos.org/nixpkgs/manual/#sec-package-naming

For consistency for the tree I've been trying to have `version` be `unstable-YYYY-MM-DD` since the rule hasn't been updated for `pname`. 

> Normally, I try to keep the latest stable version number included in the version string, as well as the number of commits since that tag, and the git hash, rather than using the date. Nix will look at version in order to determine if e.g. nix-env -u needs to upgrade a package. (Check out builtins.compareVersions for more.)

I'll have to check this again, but last time I discussed this with someone there wasn't an issue with `nix-env` and this versioning.
