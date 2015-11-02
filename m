From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetch-cargo-deps: add debug output
Date: Mon, 02 Nov 2015 14:48:59 +0000
Message-ID: <10794.patch.2389a707afb9@nixpkgs.nixlore.dev>
In-Reply-To: <10794@nixpkgs.nixlore.dev>
References: <10794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10794/commits/2389a707afb9bd03501a4a9e8fc17b91eb52d962
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... so that we can find out why there are sporadic hash mismatches.
---
 pkgs/build-support/rust/fetch-cargo-deps | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/rust/fetch-cargo-deps b/pkgs/build-support/rust/fetch-cargo-deps
index 04d33c60d30e..b119be273ba1 100755
--- a/pkgs/build-support/rust/fetch-cargo-deps
+++ b/pkgs/build-support/rust/fetch-cargo-deps
@@ -172,3 +172,8 @@ done)
 # Remove unneeded outputs
 [[ ! -d $out/registry/src ]] || rm -rf $out/registry/src
 [[ ! -d $out/git/checkouts ]] || rm -rf $out/git/checkouts
+
+# XXX: provide some debugging output to see find out why we are seeing
+# sporadic hash mismatches
+find $out ! -type f
+find $out -type f -exec sha256sum {} +
