From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib: deprecation, warnRenamed, release constants
Date: Thu, 06 Oct 2016 23:46:12 +0000
Message-ID: <19315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19315
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduce the concept of attribute deprecation.
A new library contains deprecation functions (for now only
`renamedWarning`) that annotate functions and print a deprecation
warning.

In order to manage time until a symbol is removed, we introduce release
constants that are used in the warning messages and contain release
names and dates.

The printed warning only uses a trace message at the moment, this should
be improved.

As an example, `opusTools` is renamed to `opus-tools`, with the
reasoning that the related `vorbis-tools` uses a different naming
scheme. Users on master will immediately get a warning, users of stable
channels can find out about the changed attribute from the changelog
when they update to a new release.

cc @edolstra @aszlig @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19315
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
