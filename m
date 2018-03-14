From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] Make "localizations" sane again
Date: Wed, 14 Mar 2018 19:24:27 +0000
Message-ID: <37012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37012
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This is a fairly big PR, so I'll list out what it does:

- deprecate "libintlOrEmpty". This was an ugly name for an attribute. Instead you can just use "libintl" which is an alias to gettext when libc != glibc. It now acts similarly to "libiconv" and you can add it to any derivation needing libintl (no need to use stdenv.isDarwin anymore!)
- adds setup-hook to gettext to add "-lintl" to LDFLAGS
- adds setup-hook to iconv to add "-liconv" to LDFLAGS
- removes all of the hacks adding "-liconv" and "-lintl", treewide

I'm interested in comments on whether this is a good idea!

/cc @Ericson2314 @LnL7 @copumpkin @NixOS/darwin-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37012
base-commit: e5ab8585e4cbd8b66e5033c09d7d00eb16582a2f
