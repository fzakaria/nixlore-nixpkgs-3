From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack overflow (possible infinite recursion) depending on type of git checkout
Date: Sat, 02 Feb 2019 15:28:11 +0000
Message-ID: <42379.c459973790@nixpkgs.nixlore.dev>
In-Reply-To: <42379@nixpkgs.nixlore.dev>
References: <42379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42379#issuecomment-459973790
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using `nix-build -v` I found that the last nix file it loads is `lib/sources.nix`.  using `strace`, I found that the last file of any kind that it loads is `.git/packed-refs`.  and using `gdb` I found that the overflowed stack is chock full of a bunch of regex function calls.

This leads me to believe that the problem occurs when `commitIdFromGitRepo` in `sources.nix` ends up in the clause described by this comment:

```
           # Sometimes, the file isn't there at all and has been packed away in the
           # packed-refs file, so we have to grep through it:
```

... which is running `match (".*\n([^\n ]*) " + file + "\n.*")` on the `.git/packed-refs` file.  In my current repo, that file is 2387 lines long (since I have several forks of nixpkgs as remotes).

This would also explain why the build works fine in a git worktree, since there `.git` is a file not a directory, which `commitIdFromGitRepo` clearly can't handle.
