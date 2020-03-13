From: "Kevin Stock" <kevin@kevinstock.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo: allow caller to override CARGO_HTTP_CAINFO
Date: Fri, 13 Mar 2020 15:30:15 +0000
Message-ID: <82496.patch.5a9519fb0551@nixpkgs.nixlore.dev>
In-Reply-To: <82496@nixpkgs.nixlore.dev>
References: <82496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82496/commits/5a9519fb05512d8250095d155d337ba5e312e418
X-GitHub-Login: kevinastock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noted in a previous comment, environment variables take precedent
over other ways of setting cainfo. This allows users to override cainfo
when they set the environment variable themselves.
---
 pkgs/development/compilers/rust/cargo.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
index 6625367262a0..016437654349 100644
--- a/pkgs/development/compilers/rust/cargo.nix
+++ b/pkgs/development/compilers/rust/cargo.nix
@@ -35,8 +35,8 @@ rustPlatform.buildRustPackage {
     # precedence
     wrapProgram "$out/bin/cargo" \
       --suffix PATH : "${rustc}/bin" \
-      --set CARGO_HTTP_CAINFO "${cacert}/etc/ssl/certs/ca-bundle.crt" \
-      --set SSL_CERT_FILE "${cacert}/etc/ssl/certs/ca-bundle.crt"
+      --set-default CARGO_HTTP_CAINFO "${cacert}/etc/ssl/certs/ca-bundle.crt" \
+      --set-default SSL_CERT_FILE "${cacert}/etc/ssl/certs/ca-bundle.crt"
 
     installManPage src/tools/cargo/src/etc/man/*
   '';
