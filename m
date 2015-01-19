From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx service doesn't start on reboot
Date: Mon, 19 Jan 2015 00:14:31 +0000
Message-ID: <5832.c70433665@nixpkgs.nixlore.dev>
In-Reply-To: <5832@nixpkgs.nixlore.dev>
References: <5832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5832#issuecomment-70433665
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok adding `Restart` and `RestartSec` resolved the problem.

```
[root@www:~/nixpkgs]# git diff
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 7c2d3a4..3029c96 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -99,6 +99,8 @@ in
         '';
       serviceConfig = {
         ExecStart = "${nginx}/bin/nginx -c ${configFile} -p ${cfg.stateDir}";
+        Restart = "always";
+        RestartSec = "5s";
       };
     };
```

```
[root@www:~/nixpkgs]# journalctl -b |grep -v 'rejected connection' |grep -E "DHCP|Nginx"
Jan 19 01:12:02 www systemd[1]: Starting DHCP Client...
Jan 19 01:12:02 www systemd[1]: Started DHCP Client.
Jan 19 01:12:02 www systemd[1]: Starting Nginx Web Server...
Jan 19 01:12:02 www systemd[1]: Started Nginx Web Server.
Jan 19 01:12:08 www systemd[1]: Stopping Nginx Web Server...
Jan 19 01:12:08 www systemd[1]: Starting Nginx Web Server...
Jan 19 01:12:08 www systemd[1]: Started Nginx Web Server.

[root@www:~/nixpkgs]# date
Mon Jan 19 01:14:02 CET 2015
```

systemd doc http://www.freedesktop.org/software/systemd/man/systemd.service.html
