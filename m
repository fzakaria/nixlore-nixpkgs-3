From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Grub config corrupted rendering system unbootable
Date: Fri, 12 Feb 2016 12:15:55 +0000
Message-ID: <12949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12949
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

b861bf8ddff677031e93a8e1c55311be63e0eb63 did some bad substitutions on my grub.cfg, substituting in undefined values for $kernel and $initrd.

That change needs to be reverted---I booted off a rescue system, hand-hacked the grub.cfg, then reverted that change and everything built fine again.

And then, some actual error-handling needs to be build into the script, so that it doesn't create a bogus file like that in the future, and I would recommend having it maintain some number of versions of grub.cfg, since that is otherwise unversioned, which kind of tanks the "you can rollback from anything" assertion. :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12949
