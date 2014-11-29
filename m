From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Reloading container fails due to su not being in PATH
Date: Sat, 29 Nov 2014 18:52:01 +0000
Message-ID: <5179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5179
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I can't reload contains with `systemctl reload container@uuid1`:
```
Nov 29 19:31:50 kmanager systemd[1]: Started Container 'uuid1'.
Nov 29 19:31:51 kmanager container uuid1[2930]: <<< Welcome to NixOS 14.11pre-git (x86_64) - console >>>
Nov 29 19:48:06 kmanager systemd[1]: Reloading Container 'uuid1'.
Nov 29 19:48:06 kmanager container uuid1[3935]: nsenter: failed to execute su: No such file or directory
Nov 29 19:48:06 kmanager systemd[1]: container@uuid1.service: control process exited, code=exited status=1
Nov 29 19:48:06 kmanager systemd[1]: Reload failed for Container 'uuid1'.
```
AFAICT it's a broken path for su when using nsenter. One way to fix would be this:
``` patch
--- a/nixos/modules/virtualisation/nixos-container.pl
+++ b/nixos/modules/virtualisation/nixos-container.pl
@@ -267,14 +267,14 @@ elsif ($action eq "login") {
 }

 elsif ($action eq "root-login") {
-    runInContainer("su", "root", "-l");
+    runInContainer("/var/setuid-wrappers/su", "root", "-l");
 }

 elsif ($action eq "run") {
     shift @ARGV; shift @ARGV;
     # Escape command.
     my $s = join(' ', map { s/'/'\\''/g; "'$_'" } @ARGV);
-    runInContainer("su", "root", "-l", "-c", "exec " . $s);
+    runInContainer("/var/setuid-wrappers/su", "root", "-l", "-c", "exec " . $s);
 }
```
I think the other option is to set path correctly in the unit file but I haven't tried yet.

My version:
```
[root@kmanager:~]# nixos-version 
14.11pre-git (Caterpillar)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5179
