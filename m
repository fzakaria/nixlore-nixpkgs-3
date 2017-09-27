From: "William Casarin" <jb55@jb55.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] trezor-agent: 0.9.0 -> 0.9.2
Date: Wed, 27 Sep 2017 04:12:55 +0000
Message-ID: <29831.patch.f7f287ad8bce@nixpkgs.nixlore.dev>
In-Reply-To: <29831@nixpkgs.nixlore.dev>
References: <29831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29831/commits/f7f287ad8bcef468eee1968a5a94670ef69774ed
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

trezor-agent now splits agents into different packages. This commit still points
trezor_agent to the trezor-specific agent to maintain backwards compatibility.

We should probably abstract this a bit into ledgernano_agent, keepkey_agent, etc
---
 pkgs/top-level/python-packages.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1c56fe5f1abe..e1d8ab192455 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -25802,16 +25802,18 @@ EOF
   trezor_agent = buildPythonPackage rec{
     name = "${pname}-${version}";
     pname = "trezor_agent";
-    version = "0.9.0";
+    version = "0.9.2";
 
-    src = fetchPypi {
-      inherit pname version;
-      sha256 = "1i5cdamlf3c0ym600pjklij74p8ifj9cv7xrpnrfl1b8nkadswbz";
-    };
+    src = "${pkgs.fetchFromGitHub {
+      repo = "trezor-agent";
+      owner = "romanz";
+      rev = "v${version}";
+      sha256 = "1wrmf76016ksx394l1xknnqn08sc5pid5ihri619cd83zsxpkfvk";
+    }}/agents/trezor";
 
     propagatedBuildInputs = with self; [
       trezor libagent ecdsa ed25519
-      mnemonic keepkey semver
+      mnemonic semver unidecode
     ];
 
     meta = {
