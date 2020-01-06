From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustCrate: fixup usage of `builtins.filterSource`
Date: Mon, 06 Jan 2020 23:51:20 +0000
Message-ID: <77153.patch.6383b42dae73@nixpkgs.nixlore.dev>
In-Reply-To: <77153@nixpkgs.nixlore.dev>
References: <77153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77153/commits/6383b42dae73de3d26e60252b6109054c71157f7
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While unifying most of the lib function calls I accidentially changed
the filterSource functions as well. Since there were no tests I ended
up forgetting about this case (even thought I ran into it…).
---
 pkgs/build-support/rust/build-rust-crate/helpers.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/helpers.nix b/pkgs/build-support/rust/build-rust-crate/helpers.nix
index 8c5e9dfef2f9..386d0ce7084f 100644
--- a/pkgs/build-support/rust/build-rust-crate/helpers.nix
+++ b/pkgs/build-support/rust/build-rust-crate/helpers.nix
@@ -11,14 +11,14 @@
      else
        features
    ) [] (lib.attrNames feat);
-  include = includedFiles: src: lib.filterSource (path: type:
+  include = includedFiles: src: builtins.filterSource (path: type:
      lib.any (f:
        let p = toString (src + ("/" + f));
        in
        p == path || (lib.strings.hasPrefix (p + "/") path)
      ) includedFiles
   ) src;
-  exclude = excludedFiles: src: lib.filterSource (path: type:
+  exclude = excludedFiles: src: builtins.filterSource (path: type:
     lib.all (f:
        !lib.strings.hasPrefix (toString (src + ("/" + f))) path
     ) excludedFiles
