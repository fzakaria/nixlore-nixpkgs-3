From: "Brian Olsen" <brian@maven-group.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/tests/dovecot: test sieveScripts option
Date: Sun, 25 Feb 2018 11:28:15 +0000
Message-ID: <35536.patch.f1781ee7e20a@nixpkgs.nixlore.dev>
In-Reply-To: <35536@nixpkgs.nixlore.dev>
References: <35536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35536/commits/f1781ee7e20a5e674efedf82a91ac7f0cb9e01f8
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/dovecot.nix | 73 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 67 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/dovecot.nix b/nixos/tests/dovecot.nix
index 5439387807fd..6b76e9330327 100644
--- a/nixos/tests/dovecot.nix
+++ b/nixos/tests/dovecot.nix
@@ -3,13 +3,42 @@ import ./make-test-python.nix {
 
   nodes.machine = { pkgs, ... }: {
     imports = [ common/user-account.nix ];
-    services.postfix.enable = true;
+    users.users.timmy = {
+      isNormalUser = true;
+      description = "Timmy Foobar";
+      password = "foobar";
+    };
+    services.postfix = {
+      enable = true;
+      rootAlias = "timmy";
+      extraConfig = "mailbox_transport = lmtp:unix:/var/run/dovecot2/lmtp";
+    };
     services.dovecot2 = {
       enable = true;
-      protocols = [ "imap" "pop3" ];
+      protocols = [ "imap" "pop3" "lmtp" "sieve" ];
       modules = [ pkgs.dovecot_pigeonhole ];
       mailUser = "vmail";
       mailGroup = "vmail";
+      mailboxes.Junk = {
+        specialUse = "Junk";
+        auto = "subscribe";
+      };
+      extraConfig = ''
+        mail_debug = yes
+
+        protocol lmtp {
+          postmaster_address = root@localhost
+          auth_username_format = %n
+          mail_plugins = $mail_plugins sieve
+        }
+      '';
+      sieveScripts.before = pkgs.writeText "before.sieve" ''
+        require "fileinto";
+        if header :is "X-Spam" "Yes" {
+          fileinto "Junk";
+          stop;
+        }
+      '';
     };
     environment.systemPackages = let
       sendTestMail = pkgs.writeScriptBin "send-testmail" ''
@@ -35,6 +64,19 @@ import ./make-test-python.nix {
         MAIL
       '';
 
+      sendTestMail2 = pkgs.writeScriptBin "send-testmail2" ''
+        #!${pkgs.runtimeShell}
+
+        exec sendmail -vt <<MAIL
+        From: root@localhost
+        To: alice@localhost
+        Subject: Very spammy!
+        X-Spam: Yes
+
+        This is spam!
+        MAIL
+      '';
+
       testImap = pkgs.writeScriptBin "test-imap" ''
         #!${pkgs.python3.interpreter}
         import imaplib
@@ -42,12 +84,32 @@ import ./make-test-python.nix {
         with imaplib.IMAP4('localhost') as imap:
           imap.login('alice', 'foobar')
           imap.select()
-          status, refs = imap.search(None, 'ALL')
+          status, data = imap.search(None, 'ALL')
           assert status == 'OK'
+          assert len(data) == 1
+          refs = data[0].split()
+          print(refs)
+          for num in refs:
+            status, msg = imap.fetch(num, 'BODY[TEXT]')
+            print(msg[0][1].decode("utf-8"))
           assert len(refs) == 1
           status, msg = imap.fetch(refs[0], 'BODY[TEXT]')
           assert status == 'OK'
           assert msg[0][1].strip() == b'Hello world!'
+
+          imap.select(mailbox='Junk')
+          status, data = imap.search(None, 'ALL')
+          assert status == 'OK'
+          assert len(data) == 1
+          refs = data[0].split()
+          print(refs)
+          for num in refs:
+            status, msg = imap.fetch(num, 'BODY[TEXT]')
+            print(msg[0][1].decode("utf-8"))
+          assert len(refs) == 1
+          status, msg = imap.fetch(refs[0], 'BODY[TEXT]')
+          assert status == 'OK'
+          assert msg[0][1].strip() == b'This is spam!'
       '';
 
       testPop = pkgs.writeScriptBin "test-pop" ''
@@ -66,15 +128,14 @@ import ./make-test-python.nix {
         finally:
           pop.quit()
       '';
-
-    in [ sendTestMail sendTestMailViaDeliveryAgent testImap testPop ];
+    in [ sendTestMail sendTestMailViaDeliveryAgent sendTestMail2 testImap testPop ];
   };
-
   testScript = ''
     machine.wait_for_unit("postfix.service")
     machine.wait_for_unit("dovecot2.service")
     machine.succeed("send-testmail")
     machine.succeed("send-lda")
+    machine.succeed("send-testmail2")
     machine.wait_until_fails('[ "$(postqueue -p)" != "Mail queue is empty" ]')
     machine.succeed("test-imap")
     machine.succeed("test-pop")
