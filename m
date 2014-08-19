From: "user318" <user318@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tightvnc hardcoded path to ssh binary
Date: Tue, 19 Aug 2014 07:08:31 +0000
Message-ID: <3669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3669
X-GitHub-Login: user318
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tightvnc's vncviewer have option "-via" when it makes ssh port forwarding by default to connect via remote server. And also it calls ssh by /usr/bin/ssh. From man:

```
   When  started  with  the  -via  option, vncviewer reads the VNC_VIA_CMD
   environment variable, expands patterns beginning with the  "%"  charac‐
   ter, and executes result as a command assuming that it would create TCP
   tunnel that should be used for VNC connection. If not set,  this  envi‐
   ronment variable defaults to "/usr/bin/ssh -f -L %L:%H:%R %G sleep 20".
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3669
