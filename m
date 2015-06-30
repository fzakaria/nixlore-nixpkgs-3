From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchgit` with `leaveDotGit = true` is still not completely deterministic
Date: Tue, 30 Jun 2015 18:22:53 +0000
Message-ID: <8567.c117290537@nixpkgs.nixlore.dev>
In-Reply-To: <8567@nixpkgs.nixlore.dev>
References: <8567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-117290537
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I tarred up my local copy of the cargo src tree in my `/nix/store` (which is supposed to have the old sha256 hash), and then used `nix-prefetch-git` with `--leave-dotGit` and `--fetch-submodules` to clone a new tree to see how they differ.  I have verified that `nix-prefetch-git` returned the same new sha256 hash as mentioned in issue #8566.

This is the resulting diff:
https://gist.github.com/wizeman/291be066b61e591051af

You can find the tarballs with full contents here:
https://dl.dropboxusercontent.com/u/731705/cargo-old.tar.bz2
https://dl.dropboxusercontent.com/u/731705/cargo-new.tar.bz2
