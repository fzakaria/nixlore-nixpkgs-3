From: "Joachim Schiele" <js@lastlog.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix to: ~/.nix-defexpr wasn't created
Date: Sat, 28 Feb 2015 14:32:34 +0000
Message-ID: <6606.patch.cff726a68493@nixpkgs.nixlore.dev>
In-Reply-To: <6606@nixpkgs.nixlore.dev>
References: <6606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6606/commits/cff726a68493896014ff0f93bc36b32e290da1e7
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/user-mgmt.xml | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/doc/manual/configuration/user-mgmt.xml b/nixos/doc/manual/configuration/user-mgmt.xml
index 40362fbbb23f..9414d8ec84a2 100644
--- a/nixos/doc/manual/configuration/user-mgmt.xml
+++ b/nixos/doc/manual/configuration/user-mgmt.xml
@@ -65,6 +65,15 @@ account named <literal>alice</literal>:
 <screen>
 $ useradd -m alice</screen>
 
+<para>To make all nix tools available to this new user use `su - USER` which 
+opens a login shell (==shell that loads the profile) for given user. 
+This will create the ~/.nix-defexpr symlink. So run: </para>
+
+<screen>
+$ su - alice -c "true"
+</screen>
+
+
 The flag <option>-m</option> causes the creation of a home directory
 for the new user, which is generally what you want.  The user does not
 have an initial password and therefore cannot log in.  A password can
