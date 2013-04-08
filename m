From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] premake: bump to version 4.3
Date: Mon, 08 Apr 2013 19:27:08 +0000
Message-ID: <456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aacskeys depends on premake3, so keep that version around.

The premake4 source can be built with a few different build systems and platforms. Here is the list (from premake4/build/):

codeblocks.macosx
codeblocks.unix
codeblocks.windows
codelite.macosx
codelite.unix
codelite.windows
gmake.macosx
gmake.unix
gmake.windows
vs2005
vs2008
vs2010
xcode3

Since nixpkgs runs on more than Linux, I'm not sure how to handle this. This is what I've done for the buildPhase as of now:

buildPhase = ''make -C build/gmake.unix/"

Is this ok? At least for now?

premake3 just had a top-level makefile :-)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/456
base-commit: 1f82083c20b01b0039f67f03a351eae9a284019d
