From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gobject-introspection: Improve comment in patch
Date: Fri, 22 Jan 2016 21:57:45 +0000
Message-ID: <12558.patch.b3b444a79e53@nixpkgs.nixlore.dev>
In-Reply-To: <12558@nixpkgs.nixlore.dev>
References: <12558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12558/commits/b3b444a79e53d4362a5995d01401b732f0b67eef
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the comment needed explanation, that it's about temporary build
files, this should do better.

Thanks again to @lethalman for pointing that out.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 .../gobject-introspection/absolute_shlib_path.patch         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/gobject-introspection/absolute_shlib_path.patch b/pkgs/development/libraries/gobject-introspection/absolute_shlib_path.patch
index 84f303b42a0d..1cec9c1e1a55 100644
--- a/pkgs/development/libraries/gobject-introspection/absolute_shlib_path.patch
+++ b/pkgs/development/libraries/gobject-introspection/absolute_shlib_path.patch
@@ -49,7 +49,7 @@ index 89ec193..8ee92c3 100755
      group = get_preprocessor_option_group(parser)
      parser.add_option_group(group)
 diff --git a/giscanner/shlibs.py b/giscanner/shlibs.py
-index 838d343..35b6dab 100644
+index 838d343..ca7fc0d 100644
 --- a/giscanner/shlibs.py
 +++ b/giscanner/shlibs.py
 @@ -53,10 +53,24 @@ def _resolve_libtool(options, binary, libraries):
@@ -67,8 +67,8 @@ index 838d343..35b6dab 100644
 +            # First match Nix store paths because they need to be absolute.
 +            (?:%s(?:/[^/]*)+)
 +            # Everything else not a store path remains relative, because we
-+            # would end up having absolute build paths in the resulting GIR
-+            # file.
++            # would end up with temporary paths that are only valid during
++            # build time in the resulting GIR file.
 +            | (?<=/)
 +          )
 +          # And finally the library itself:
