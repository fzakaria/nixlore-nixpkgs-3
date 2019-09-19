From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/25] doc: re-format
Date: Thu, 19 Sep 2019 11:08:13 +0000
Message-ID: <69090.patch.7b0ce6b87709@nixpkgs.nixlore.dev>
In-Reply-To: <69090@nixpkgs.nixlore.dev>
References: <69090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69090/commits/7b0ce6b877091c93abbd57625624d1eedb600718
X-GitHub-Login: luke-clifton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/coding-conventions.xml            |  306 ++----
 doc/configuration.xml                 |  184 +---
 doc/contributing.xml                  |   15 +-
 doc/cross-compilation.xml             |  390 +-------
 doc/functions.xml                     |    3 +-
 doc/functions/appimagetools.xml       |   32 +-
 doc/functions/debug.xml               |   11 +-
 doc/functions/dockertools.xml         |  224 +----
 doc/functions/fetchers.xml            |   78 +-
 doc/functions/fhs-environments.xml    |   38 +-
 doc/functions/generators.xml          |   25 +-
 doc/functions/library.xml             |    3 +-
 doc/functions/library/asserts.xml     |   13 +-
 doc/functions/library/attrsets.xml    |  145 +--
 doc/functions/nix-gitignore.xml       |   24 +-
 doc/functions/ocitools.xml            |   26 +-
 doc/functions/overrides.xml           |   95 +-
 doc/functions/prefer-remote-fetch.xml |    8 +-
 doc/functions/shell.xml               |    4 +-
 doc/functions/snaptools.xml           |   31 +-
 doc/functions/trivial-builders.xml    |   46 +-
 doc/languages-frameworks/beam.xml     |  163 +---
 doc/languages-frameworks/bower.xml    |   71 +-
 doc/languages-frameworks/coq.xml      |   20 +-
 doc/languages-frameworks/gnome.xml    |  185 +---
 doc/languages-frameworks/go.xml       |   73 +-
 doc/languages-frameworks/index.xml    |    7 +-
 doc/languages-frameworks/java.xml     |   40 +-
 doc/languages-frameworks/lua.xml      |   20 +-
 doc/languages-frameworks/ocaml.xml    |   32 +-
 doc/languages-frameworks/perl.xml     |   98 +-
 doc/languages-frameworks/qt.xml       |   60 +-
 doc/languages-frameworks/ruby.xml     |   37 +-
 doc/languages-frameworks/texlive.xml  |   27 +-
 doc/meta.xml                          |  164 +---
 doc/multiple-output.xml               |  158 +--
 doc/overlays.xml                      |   93 +-
 doc/package-notes.xml                 |  262 +----
 doc/package-specific-user-notes.xml   |  175 +---
 doc/platform-notes.xml                |   34 +-
 doc/quick-start.xml                   |  144 +--
 doc/release-notes.xml                 |  260 ++---
 doc/reviewing-contributions.xml       |  160 +--
 doc/stdenv.xml                        | 1299 +++++--------------------
 doc/submitting-changes.xml            |  171 +---
 45 files changed, 1105 insertions(+), 4349 deletions(-)

[nixlore: this patch is 688846 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/coding-conventions.xml b/doc/coding-conventions.xml
diff --git a/doc/configuration.xml b/doc/configuration.xml
diff --git a/doc/contributing.xml b/doc/contributing.xml
diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
diff --git a/doc/functions.xml b/doc/functions.xml
diff --git a/doc/functions/appimagetools.xml b/doc/functions/appimagetools.xml
diff --git a/doc/functions/debug.xml b/doc/functions/debug.xml
diff --git a/doc/functions/dockertools.xml b/doc/functions/dockertools.xml
diff --git a/doc/functions/fetchers.xml b/doc/functions/fetchers.xml
diff --git a/doc/functions/fhs-environments.xml b/doc/functions/fhs-environments.xml
diff --git a/doc/functions/generators.xml b/doc/functions/generators.xml
diff --git a/doc/functions/library.xml b/doc/functions/library.xml
diff --git a/doc/functions/library/asserts.xml b/doc/functions/library/asserts.xml
diff --git a/doc/functions/library/attrsets.xml b/doc/functions/library/attrsets.xml
diff --git a/doc/functions/nix-gitignore.xml b/doc/functions/nix-gitignore.xml
diff --git a/doc/functions/ocitools.xml b/doc/functions/ocitools.xml
diff --git a/doc/functions/overrides.xml b/doc/functions/overrides.xml
diff --git a/doc/functions/prefer-remote-fetch.xml b/doc/functions/prefer-remote-fetch.xml
diff --git a/doc/functions/shell.xml b/doc/functions/shell.xml
diff --git a/doc/functions/snaptools.xml b/doc/functions/snaptools.xml
diff --git a/doc/functions/trivial-builders.xml b/doc/functions/trivial-builders.xml
diff --git a/doc/languages-frameworks/beam.xml b/doc/languages-frameworks/beam.xml
diff --git a/doc/languages-frameworks/bower.xml b/doc/languages-frameworks/bower.xml
diff --git a/doc/languages-frameworks/coq.xml b/doc/languages-frameworks/coq.xml
diff --git a/doc/languages-frameworks/gnome.xml b/doc/languages-frameworks/gnome.xml
diff --git a/doc/languages-frameworks/go.xml b/doc/languages-frameworks/go.xml
diff --git a/doc/languages-frameworks/index.xml b/doc/languages-frameworks/index.xml
diff --git a/doc/languages-frameworks/java.xml b/doc/languages-frameworks/java.xml
diff --git a/doc/languages-frameworks/lua.xml b/doc/languages-frameworks/lua.xml
diff --git a/doc/languages-frameworks/ocaml.xml b/doc/languages-frameworks/ocaml.xml
diff --git a/doc/languages-frameworks/perl.xml b/doc/languages-frameworks/perl.xml
diff --git a/doc/languages-frameworks/qt.xml b/doc/languages-frameworks/qt.xml
diff --git a/doc/languages-frameworks/ruby.xml b/doc/languages-frameworks/ruby.xml
diff --git a/doc/languages-frameworks/texlive.xml b/doc/languages-frameworks/texlive.xml
diff --git a/doc/meta.xml b/doc/meta.xml
diff --git a/doc/multiple-output.xml b/doc/multiple-output.xml
diff --git a/doc/overlays.xml b/doc/overlays.xml
diff --git a/doc/package-notes.xml b/doc/package-notes.xml
diff --git a/doc/package-specific-user-notes.xml b/doc/package-specific-user-notes.xml
diff --git a/doc/platform-notes.xml b/doc/platform-notes.xml
diff --git a/doc/quick-start.xml b/doc/quick-start.xml
diff --git a/doc/release-notes.xml b/doc/release-notes.xml
diff --git a/doc/reviewing-contributions.xml b/doc/reviewing-contributions.xml
diff --git a/doc/stdenv.xml b/doc/stdenv.xml
diff --git a/doc/submitting-changes.xml b/doc/submitting-changes.xml

The whole patch: https://github.com/NixOS/nixpkgs/commit/7b0ce6b877091c93abbd57625624d1eedb600718.patch
