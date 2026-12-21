From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] pyroscope: allow local networking on darwin
Date: Mon, 21 Dec 2026 12:55:50 +0000
Message-ID: <605512.patch.79fbf1c32c4b@nixpkgs.nixlore.dev>
In-Reply-To: <605512@nixpkgs.nixlore.dev>
References: <605512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605512/commits/79fbf1c32c4b69124f4ad546de0144d9a7cef348
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/py/pyroscope/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/py/pyroscope/package.nix b/pkgs/by-name/py/pyroscope/package.nix
index 7a2033a8ff27..c0fafb83ef5e 100644
--- a/pkgs/by-name/py/pyroscope/package.nix
+++ b/pkgs/by-name/py/pyroscope/package.nix
@@ -32,6 +32,8 @@ buildGoModule (finalAttrs: {
     "-X=github.com/grafana/pyroscope/v2/pkg/util/build.BuildDate=1970-01-01T00:00:00Z"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   # We're overriding the version in 'ldFlags', so we should check that the
   # derivation 'version' string is found in 'pyroscope --version'.
   nativeInstallCheckInputs = [ versionCheckHook ];
