From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] fetchgit: add record-playback
Date: Tue, 27 Oct 2015 19:20:14 +0000
Message-ID: <10652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10652
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(This is just a proof-of-concept; requesting feedback)

Many build scripts assume the ability to run git commands such as
'ls-files' or 'describe'. But unless fetchgit removes `.git`, the source
is non-deterministic (see https://github.com/NixOS/nixpkgs/issues/8567).

This patch arranges for fetchgit to record the output of various
commands at fetch time, and playback that output at build time.

TODO: fetchgit currently requires leaveDotGit when deepClone is used,
the latter giving a functioning `git describe`. But with
record-playback, the `.git` should still be removed.

Example:

```
{ stdenv, fetchgitRecord, record-playback }:

in stdenv.mkDerivation rec {

  src = fetchgitRecord {
    url = "git://someurl";
    rev = "some-revision";
    sha256 = "xxxxxxx";
    recordCommands = [ "ls-files -z" ];
  };

  buildInputs = [ record-playback ];

  ...
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10652
base-commit: 736e2b14158c1bd39a74342e6645cc532594720f
