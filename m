From: "Melle" <MelleB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Minor fix for virtualenv example in nix-shell
Date: Wed, 19 Sep 2018 19:07:25 +0000
Message-ID: <46909.patch.ed725992ba5f@nixpkgs.nixlore.dev>
In-Reply-To: <46909@nixpkgs.nixlore.dev>
References: <46909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46909/commits/ed725992ba5f3ba86f3a3121be1cdab0d03eff7a
X-GitHub-Login: MelleB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #43737

Based on suggestion mentioned in https://github.com/NixOS/nixpkgs/issues/39558#issuecomment-395429328
---
 doc/languages-frameworks/python.section.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 5eabb866654e..a83daf9774d0 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -997,6 +997,7 @@ stdenv.mkDerivation {
   SOURCE_DATE_EPOCH=$(date +%s)
   virtualenv --no-setuptools venv
   export PATH=$PWD/venv/bin:$PATH
+  export PYTHONPATH=venv/lib/python2.7/site-packages/:$PYTHONPATH
   pip install -r requirements.txt
   '';
 }
