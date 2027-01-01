From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] bash: pin the initial locale for help tests
Date: Fri, 01 Jan 2027 19:36:00 +0000
Message-ID: <610257.patch.0114e2bc05fe@nixpkgs.nixlore.dev>
In-Reply-To: <610257@nixpkgs.nixlore.dev>
References: <610257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610257/commits/0114e2bc05feb0193bc752667a0854b7f1b4e171
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bash truncates help output one character earlier in UTF-8. The first
listing expects C.

Upstream: https://lists.gnu.org/archive/html/bug-bash/2027-01/msg00001.html
Assisted-by: Codex, GPT-6.3-Astra medium
---
 pkgs/shells/bash/fix-builtins-tests.patch | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/shells/bash/fix-builtins-tests.patch b/pkgs/shells/bash/fix-builtins-tests.patch
index cd7b598a7713..7d001edd8c91 100644
--- a/pkgs/shells/bash/fix-builtins-tests.patch
+++ b/pkgs/shells/bash/fix-builtins-tests.patch
@@ -1,3 +1,19 @@
+Bash truncates the source synopsis one character earlier in UTF-8.
+Run the first help listing in C and keep the second in en_US.UTF-8.
+Submitted upstream: https://lists.gnu.org/archive/html/bug-bash/2027-01/msg00001.html
+
+diff --git tests/builtins.tests tests/builtins.tests
+--- tests/builtins.tests
++++ tests/builtins.tests
+@@ -308,7 +308,7 @@
+ ${THIS_SH} ./builtins9.sub
+
+ # help tests
+-${THIS_SH} ./builtins10.sub
++LC_ALL=C ${THIS_SH} ./builtins10.sub
+
+ # ulimit tests
+ ${THIS_SH} ./builtins11.sub
 diff --git tests/builtins.right tests/builtins.right
 index d708c18..32b2cfd 100644
 --- tests/builtins.right
