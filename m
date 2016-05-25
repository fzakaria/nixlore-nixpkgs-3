From: "yacinehmito" <yacinehmito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Additions to the Idris platform
Date: Wed, 25 May 2016 19:53:45 +0000
Message-ID: <15706.c221687620@nixpkgs.nixlore.dev>
In-Reply-To: <15706@nixpkgs.nixlore.dev>
References: <15706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15706#issuecomment-221687620
X-GitHub-Login: yacinehmito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I kept the commit messages short ; I'll detail the reasons of the second commit here.

To install packages in the global scope, the platform worked fine. The problem was with nix-shell.
Say I am developing an Idris package using NixOS. I'll create this `default.nix` file:
``` nix
with import <nixpkgs>;
with pkgs.idrisPackages;
build-idris-package {
  name = "mypkg";
  propagatedBuildInputs = [ prelude base ];
}
```
Doing `nix-shell` will work only once because the hook creates an `idris-libs` folder in the root directory. If I leave the shell and do `nix-shell` again, it refuses to spawn a new shell because creating `idris-libs` fail. Adding the `-p` option silences this ; if the directory already exists, it keeps it instead of failing.

Now, it's the symbolic links that cause problems. The hook tries to create them although some of the same name already exist. The `-f` option forces the creation of the links.

With those two small changes, you can use the Idris platform locally for development without running into issues. The obvious drawback is that you should never have an `idris-libs` top-level folder. It seems reasonable (the `npm` community has the similar `node_modules` for example).

I guess we could add a parameter to allow a derivation to specify the folder name. Ideally, Idris would allow multiple directories in the `IDRIS_LIBRARY_PATH` environment variable so we wouldn't need symlinks.

As for the added points in the TODO list, I noticed two things:
- The derivations don't allow a `version` attribute. It would be a nice addition.
- Currently the script scans the directory and creates derivations automatically. This is in stark contrast with other language specific platforms in Nix where every derivation is imported explicitly in a top-level file. Your solution reduces boilerplate code but also reduces discoverability and customization.
