From: "rbrewer123" <rbrewer123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vixie cron email not accepted by gmail
Date: Mon, 07 Oct 2019 02:46:58 +0000
Message-ID: <70562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70562
X-GitHub-Login: rbrewer123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If the default nixos 19.03 cron (vixie cron) sends an email that is forwarded to a gmail account, it is rejected by gmail due to an invalid "From:" line.

**To Reproduce**
Steps to reproduce the behavior:
1. Set networking.defaultMailServer.root to forward to a gmail account.
2. Set up a cron job via services.cron.systemCronJobs.
3. email sent by cron is rejected by the gmail account.

**Expected behavior**
Cron emails should be properly forwarded to gmail.

**Additional context**
Forwarding cron emails to gmail used to work fine. It seems gmail has tightened their "From:" policy sometime in the last 6 months or so. It seems that the “From: root" is not acceptable to gmail anymore, but “From: root@host" is acceptable.

I have spent some time trying various things to fix this issue.  The following patch to cron seems to work:
```
diff -u cron_4.1.orig/do_command.c cron_4.1/do_command.c
--- cron_4.1.orig/do_command.c	2019-10-05 13:52:14.687920664 -0400
+++ cron_4.1/do_command.c	2019-10-05 14:50:08.095668180 -0400
@@ -417,7 +417,8 @@
 					perror(mailcmd);
 					(void) _exit(ERROR_EXIT);
 				}
-				fprintf(mail, "From: root (Cron Daemon)\n");
+				fprintf(mail, "From: Cron Daemon <root@%s>\n",
+                                        hostname);
 				fprintf(mail, "To: %s\n", mailto);
 				fprintf(mail, "Subject: Cron <%s@%s> %s\n",
 					usernm, first_word(hostname, "."),
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70562
