From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fetchgit: output improvements
Date: Sun, 13 Dec 2015 06:35:14 +0000
Message-ID: <11671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11671
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use fetchgit a lot, but scrubbing through the output to copy/paste out the revision hash and the digest hash (both long hashes) can be tedious. So I thought perhaps `nix-prefetch-git` should just print out a valid nix expression, like so:

```
$ nix-prefetch-git $PWD --quiet
{
  url = "/home/tim/dev/nix/nixpkgs";
  rev = "d27f16399d9e5459bf7a829b7f18e8a7eee314be";
  sha256 = "453b04608f0ca057e26f9c45cfa65630f09bfb3d5492ae338801bd4b14befd68";
}
```

This is very easy to copy/paste, and you can even redirect the result into a file and then directly import it as e.g. `fetchgit (import ./git-rev.nix)` (obviously you'd need to use a public URL instead of a local path in that case)

This patch also implements the `--qiet` flag. It previously respected an inherited `$QUIET` var, but this wasn't used consistently.

Any scripts relying on the old output will break, but I don't know how common that is likely to be.

I haven't touched any of the other `prefetch` scripts yet, but if this goes ahead I expect I'd like to at least do the same to the `url` fetcher, since that is the other main one I use myself.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11671
base-commit: 04422bb3ca8f1c09ac45817f6926199f9bfbf84f
