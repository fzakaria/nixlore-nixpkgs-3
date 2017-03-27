From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to fix substitute stdenv command in setup.sh?
Date: Mon, 27 Mar 2017 03:38:31 +0000
Message-ID: <24372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24372
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've stumbled on this during ee39d4b98a285bb2812c6e6ab51f4038ac013173.

So the problem with `substitute` is that it replaces the whole content sequentially.

This has the (IMO) unwanted side-effect that to-be-replaced content from other to-be-replaced content is replaced, which I think can lead to unexpected behaviour, especially within `--subst-var`.

To illustrate what I mean:
```nix
with import <nixpkgs> {};
runCommand "test.txt" {
  src = writeText "to_substitute.txt" "@aaa@\n@bbb@\n";
  aaa = "content of aaa";
  bbb = "content of bbb and aaa (@aaa@)";
} "substituteAll \"$src\" \"$out\""
```
The resulting output of this is:
```
content of aaa
content of bbb and aaa (content of aaa)
```
While looking to fix this, I found out that this isn't easy to address, but I've come up with a few solutions so far:

  1. Use `sed` for substitution (because we already use `sed` in `setup.sh`) and escape the regex special characters appropriately. Unfortunately the solution is [very hacky](http://stackoverflow.com/a/29613573).
  2. Use `awk` with a hacky approach by splicing together strings.
  3. Implement a even more hacky approach using plain shell, by splicing the original content and concatenating the spliced chunks with the content we want to replace.
  4. Re-implement `substitute` in another language, like for example C.
  5. Use a simple replace utility instead, like [FART](http://fart-it.sourceforge.net/), [rpl](http://rpl.sourceforge.net/) or [`replace` from MySQL/MariaDB](https://github.com/MariaDB/server/blob/10.1/extra/replace.c).

Another suggestion/idea to solve this properly?

I'd go for option 4 in this case, so we have a tool that's specially useful for our purposes only, without the need to have a `substitute` function in `setup.sh` at all.

Cc: @vcunat, @edolstra, @viric, @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24372
