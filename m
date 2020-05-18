From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: split name into pname/version for unstable packages
Date: Mon, 18 May 2020 17:24:37 +0000
Message-ID: <88023.c630326316@nixpkgs.nixlore.dev>
In-Reply-To: <88023@nixpkgs.nixlore.dev>
References: <88023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88023#issuecomment-630326316
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Come to think of it, is the behaviour where `nix-env` won't upgrade to unstable versions because it sees them as different package names due to the `-unstable` actually desirable? It means that someone upgrading to a NixOS version that moved a package from an outdated stable release to a git commit will remain stuck on the old package indefinitely, won't it?

It seems to me that usually if a package has moved to an unstable version it's for good reason, and we'd want users to be running that version. There's a distinction between "unstable package you don't want to install yet" and "package that uses an unstable revision as a base", and it seems like the former belongs more in the domain of "what nixpkgs branch you run" rather than "what version of a package you have installed".

To be clear, this is an argument for removing the `-unstable` from the package name. I think I would now prefer (c) of the options listed, as `version = "YYYY-MM-DD-unstable"` should both parse correctly by `parseDrvName`/nix-env, and explicitly mark unstable versions as distinct from upstream releases that happen to use that versioning format.
