From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Just strip everything by default, fully tested version :-)
Date: Mon, 09 May 2016 22:59:47 +0000
Message-ID: <15339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15339
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the same PR as #15087, but fully tested and modified to take into account the discovered bugs.

Stdenv now supports the `dontStripPath` attribute which is the black-list version of the former `stripDebugList` and `stripAllList` (maintained for compatibility).

These three variables now support bash globbing, as explained in the updated manual.
`stripDebugList = [ "bin" "lib/libpretty.so" "modules/*.so" ]` are three valid expressions, expanded under `$prefix/`.

It appears that this PR _can_ break stuff. Sometimes strip will fail with slightly different error messages than the expected ones. It seems to come from its structure, where the file type is recognised and handled by a custom handler, which in turn may fail with custom errors that we cannot (and dont want to) catch. For these cases, we will need to update the derivation wit a `dontStripList` argument. The only example of this I have encountered is swig. Some template text file presumably looks like one of the supported binary formats, but truncated. The error message is quite different from the basic truncation error.

A similar issue occurred with go which ships sample binaries for testing purposes. These are allegedly ELF's, but not to `strip`'s liking.

Finally, I could not resist the pleasure of removing some superfluous stripDebugList's :-).

The build is successful for `nix-build -A samba -A go -A flashplayer -A mesa_noglu -A apacheHttpd -A syslinux -A avrgcclibc`, which is already a good panel of derivations. (Well, at least it takes a few hours on my quad-core, and at least one hour for gcc alone.) (BTW, the build is not successful for nss, but it's not my fault, it comes from https://github.com/NixOS/nixpkgs/commit/d71a4851e8a2ef52f6d806d65822290cdbae8804#commitcomment-17408979, which in turn calls for a refactoring of my `stripDirs` function into a generic wrapper for find, but let's leave this for later.)

Closes #14821, #14822, #14823, #14824.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15339
base-commit: 2d381653e280c9b4907620b7dfa5e036edd143b7
