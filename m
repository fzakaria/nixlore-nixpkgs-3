From: "Franklin Yu" <franklinyu@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add note for necessary step of setting password
Date: Fri, 15 May 2020 05:25:27 +0000
Message-ID: <87863.patch.69f6ca7421ad@nixpkgs.nixlore.dev>
In-Reply-To: <87863@nixpkgs.nixlore.dev>
References: <87863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87863/commits/69f6ca7421ada0559cbfe3a60e3ca41db009011d
X-GitHub-Login: FranklinYu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/installation/installing.xml | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
index 673df8f2e4c4..41862e8c5698 100644
--- a/nixos/doc/manual/installation/installing.xml
+++ b/nixos/doc/manual/installation/installing.xml
@@ -442,7 +442,11 @@ Retype new UNIX password: ***</screen>
       <para>
        For unattended installations, it is possible to use
        <command>nixos-install --no-root-passwd</command> in order to disable
-       the password prompt entirely.
+       the password prompt entirely. Note that at least one user with valid
+       password is required; you can do this later with
+       <command>chpasswd --root /mnt</command> (unattended version for
+       <command>passwd</command>). Be aware of security implication of setting
+       password non-interactively.
       </para>
      </note>
     </para>
