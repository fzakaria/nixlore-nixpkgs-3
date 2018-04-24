From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub inconsistent hash
Date: Tue, 24 Apr 2018 20:38:27 +0000
Message-ID: <39308.c384071964@nixpkgs.nixlore.dev>
In-Reply-To: <39308@nixpkgs.nixlore.dev>
References: <39308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39308#issuecomment-384071964
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a hypothetical darling Nix build could inject that symlink at build time on Linux rather than at fetch time on all platforms. So the fetcher removes it unconditionally, and then you have an `postUnpack = lib.optionalString isLinux "ln -s ..";` in your build to make case line up.

Edit: the fetcher needs to be careful too, because when unpacking the file, it's not guaranteed (I think) which case gets unpacked first, so in some cases the symlink can overwrite the file and in other cases the file can overwrite the symlink. And of course, you can't just blindly remove the overlapping file in `postFetch` 😄 

Someday we can assume APFS across the board and then just stick the Nix store and build staging areas on a case-sensitive mount.
