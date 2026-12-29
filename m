From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.14.1 -> 0.14.3
Date: Tue, 29 Dec 2026 13:33:52 +0000
Message-ID: <606374.c8187225737@nixpkgs.nixlore.dev>
In-Reply-To: <606374@nixpkgs.nixlore.dev>
References: <606374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606374#issuecomment-8187225737
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index 787d7793bd..16036ae2f4 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -199,7 +199,7 @@ python3Packages'.buildPythonApplication (finalAttrs: {
     ++ sqlalchemy.optional-dependencies.asyncio
     ++ starsessions.optional-dependencies.redis;
 
-  optional-dependencies = with python3Packages; {
+  optional-dependencies = with python3Packages'; {
     postgres = [
       pgvector
       psycopg2-binary
```

is enough to fix the tests
