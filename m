From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Source can't get extracted when git tag contains /
Date: Mon, 06 Jan 2020 10:38:30 +0000
Message-ID: <77004.c571090294@nixpkgs.nixlore.dev>
In-Reply-To: <77004@nixpkgs.nixlore.dev>
References: <77004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77004#issuecomment-571090294
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately,  is a issue with fetchFromGitLab.
See: https://github.com/NixOS/nixpkgs/issues/48215 https://gitlab.com/gitlab-org/gitlab-ce/issues/38537.

you can use the following workaround
```diff
--- old.nix
+++ new.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     domain = "salsa.debian.org";
     owner = "debian";
     repo = pname;
-    rev = "debian/${version}";
+    rev = "debian%2F${version}"; # %2F = urlquote("/")
     sha256 = "146pra7dcpbdikjfsk2j37g873vdf8f2y82mg875k7vp9n97n25l";
   };
```
duplicated of https://github.com/NixOS/nixpkgs/issues/65796
