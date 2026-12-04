From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nixpkgs-manual: document the pinned development scope
Date: Fri, 04 Dec 2026 12:55:02 +0000
Message-ID: <597489.patch.a503d71944d1@nixpkgs.nixlore.dev>
In-Reply-To: <597489@nixpkgs.nixlore.dev>
References: <597489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597489/commits/a503d71944d1482d39ff778f0d69ff5f2838b75e
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/README.md | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/doc/README.md b/doc/README.md
index ebdf9330e3e0..31f40c416a8d 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -41,6 +41,12 @@ If the `nixos-render-docs` source-code changes, `devmode` must be restarted.
 To build the documentation, run `nix-build doc`.
 A successful build is stored in `./result/share/doc/nixpkgs/manual.html`.
 
+### Pinned scope
+
+The `nixpkgs-manual` top-level attribute is—as most packages are—built in the scope of the current workdir.
+The `default.nix` and `shell.nix` in this directory use a different scope.
+For convenience, they use a checkout for which the public cache is populated.
+
 ### Updating redirects
 
 After adding content or moving it to another page, update the [redirects file](../pkgs/by-name/ni/nixos-render-docs/README.md#redirects-system) within the developer environment:
