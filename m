From: "Amar1729" <Amar1729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cdrtools broken on darwin
Date: Mon, 08 Jul 2019 17:16:18 +0000
Message-ID: <60357.c509314402@nixpkgs.nixlore.dev>
In-Reply-To: <60357@nixpkgs.nixlore.dev>
References: <60357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60357#issuecomment-509314402
X-GitHub-Login: Amar1729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blissdev 
- add `  allowUnsupportedSystem = true;` to my `~/.config/nixpkgs/config.nix`
- comment `buildInputs = [ acl libcap ];` in the local clone of nixpkgs: `pkgs/applications/misc/cdrtools/default.nix`
- attempt to build with `nix-build . -A cdrtools`

See if you run into errors trying to build it like that. You may need to add `darwin.IOKit` as a dependency, that's what I seemed to run into but couldn't get farther than that.

Trying to build it on its own with `make` works for me too but that's because the makefile just redirects to using cdrtools' bundled `smake` I think.



Edit:
No clue what's different, but I think something changed in the nix-bundled darwin frameworks which now allows this to be built. See my pr
