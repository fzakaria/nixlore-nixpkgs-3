From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pythonPackages.emoji: specify checkPhase
Date: Sun, 13 Mar 2016 16:54:25 +0000
Message-ID: <13894.patch.4a531165b57b@nixpkgs.nixlore.dev>
In-Reply-To: <13894@nixpkgs.nixlore.dev>
References: <13894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13894/commits/4a531165b57b03a466199118ada0a1f79ce0daef
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fda682b6da28..562103c8dbcb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12910,6 +12910,8 @@ in modules // {
 
     buildInputs = with self; [ nose ];
 
+    checkPhase = ''nosetests'';
+
     meta = {
       description = "Emoji for Python";
       homepage = https://pypi.python.org/pypi/emoji/;
