From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clean up abandoned branches of nixpkgs
Date: Sun, 10 Jan 2016 04:47:44 +0000
Message-ID: <12288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12288
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some might be valuable for historic purposes, but others just junk up our repo, retain unnecessary stuff, and otherwise make the repo feel messy.

Here's a list of all non-major branches:

```
2015-12-14 10:29:29 +0100 4 weeks ago Luca Bruno origin/closure-size
2015-12-09 18:08:18 +0100 4 weeks ago Domen Kožar origin/bash-42
2015-12-04 17:02:13 +0100 5 weeks ago Pascal Wittmann origin/pSub-patch-1
2015-12-02 14:46:58 +0100 5 weeks ago aszlig origin/nixpart
2015-11-26 17:31:10 +0100 6 weeks ago Domen Kožar origin/buildPythonPackage+wheels
2015-11-23 12:26:50 -0800 7 weeks ago Jude Taylor origin/single-underscore
2015-11-20 19:58:46 -0800 7 weeks ago Jude Taylor origin/sandbox-profiles
2015-10-30 15:47:37 +0100 2 months ago Eelco Dolstra origin/systemd-219
2015-10-27 13:10:43 -0700 2 months ago Jude Taylor origin/darwin-callpackage
2015-10-09 08:36:02 -0700 3 months ago Jude Taylor origin/darwin-full-purity
2015-09-25 06:00:16 -0400 4 months ago Charles Strahan origin/meteor
2015-09-05 22:32:47 +0200 4 months ago Domen Kožar origin/atom_1_0_11
2015-08-19 13:16:23 +0200 5 months ago Benno Fünfstück origin/remove-env-pkg-config-path
2015-08-19 11:23:28 +0200 5 months ago Benno Fünfstück origin/haskell-fix-override
2015-08-11 18:10:50 +0200 5 months ago Damien Cassou origin/update-backintime-1.1.6
2015-07-27 22:44:07 -0700 6 months ago James Cook origin/release-14.04
2015-05-25 10:58:26 -0500 8 months ago Austin Seipp origin/nixos/hardened
2015-04-08 19:43:11 +0000 9 months ago Aristid Breitkreuz origin/slightly-faster-qt-build
2015-02-13 20:38:38 +0100 11 months ago Domen Kožar origin/mkcast
2015-01-25 01:42:50 +0100 12 months ago Jaka Hudoklin origin/darwin-next
2015-01-18 19:21:49 +0100 12 months ago Domen Kožar origin/crashplan
2015-01-08 11:39:37 -0800 1 year ago James Cook origin/release-13.10
2015-01-08 10:25:04 +0100 1 year ago Domen Kožar origin/staging.patchShebangs
2014-11-27 12:56:18 +0100 1 year, 1 month ago Domen Kožar origin/networkmanager_0_8_10
2014-11-04 13:28:31 +0100 1 year, 2 months ago Eelco Dolstra origin/darwin-clang-stdenv
2014-10-08 19:46:41 +0200 1 year, 3 months ago Aristid Breitkreuz origin/xpra14
2014-05-20 15:20:29 -0500 1 year, 8 months ago Austin Seipp origin/grsec-stdenv
2014-04-23 10:58:55 -0400 1 year, 9 months ago Shea Levy origin/gcc-4.9.0
2014-04-07 10:03:45 -0400 1 year, 9 months ago Shea Levy origin/no-requireFile
2014-03-05 11:28:03 -0500 1 year, 10 months ago Shea Levy origin/mkMap
2013-01-21 12:12:03 +0100 3 years ago Florian Friesdorf origin/upstart
2012-12-12 05:45:16 +0100 3 years, 1 month ago aszlig origin/unity
2012-04-05 14:50:31 +0000 3 years, 9 months ago Yury G. Kudryashov origin/kmod-lib-modules
2011-09-13 22:09:22 +0000 4 years, 4 months ago Eelco Dolstra origin/syscall-tracing
2009-12-22 00:17:42 +0000 6 years ago Ludovic Courtès origin/gnu-kfreebsd
2009-12-02 17:01:52 +0000 6 years ago Rob Vermaas origin/x86_64-darwin
2008-03-27 18:03:39 +0000 8 years ago Eelco Dolstra origin/purity-test
2007-04-16 21:49:37 +0000 9 years ago Armijn Hemel origin/cross-compilation
2004-05-03 14:46:55 +0000 12 years ago Eelco Dolstra origin/0.5-stable
2003-09-24 09:05:59 +0000 12 years ago Eelco Dolstra origin/logistics
2003-08-06 14:57:37 +0000 12 years ago Eelco Dolstra origin/freebsd-losser
```

It seems like the following branches should be possible to delete without much regret. If nobody objects, I'd like to delete all or most of these:
- origin/freebsd-losser: ancient
- origin/logistics: ancient
- origin/0.5-stable: ancient, could perhaps be a tag instead if we want it for nostalgia
- origin/cross-compilation: ancient
- origin/purity-test: ancient
- origin/x86_64-darwin: ancient
- origin/gnu-kfreebsd: old, probably not very useful
- origin/syscall-tracing: some sort of test that wasn't merged?
- origin/kmod-lib-modules: old
- origin/upstart: looks fully merged
- origin/no-requireFile: looks like the approach was abandoned in favor of blocking unfree by default
- origin/xpra14: seems unnecessary. Right, @aristidb?
- origin/darwin-clang-stdenv: definitely not needed anymore
- origin/networkmanager_0_8_10: @domenkozar worth keeping or obsolete?
- origin/darwin-next: darwin is in a very different place today
- origin/mkcast: looks like someone else added it since then
- origin/slightly-faster-qt-build: a quick experiment by @aristidb?
- origin/release-14.04: should probably just be a tag at this point
- origin/update-backintime-1.1.6: already merged
- origin/atom_1_0_11: package is now newer than the update was making it
- origin/meteor: not merged but pushed separately
- origin/systemd-219: merged, and branch name ended up being horribly wrong anyway :smile: 

Possibly interesting unmerged branches:
- origin/mkMap: looks possibly handy. @shlevy, is it still relevant?
- origin/unity: looks sort of intriguing but I think @aszlig abandoned it?
- origin/gcc-4.9.0: is it time to upgrade? Or should we just go to 5.0 at this point? I think @wkennington has already done the work there if we want it.
- origin/grsec-stdenv: pretty appealing. @wizeman @thoughtpolice @vcunat is this worth keeping/reviving?
- origin/staging.patchShebangs: @domenkozar worth reviving?
- origin/crashplan: @domenkozar is this still worth keeping around?
- origin/darwin-full-purity: @pikajude is this something you still want?
- origin/darwin-callpackage: @pikajude still interested?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12288
