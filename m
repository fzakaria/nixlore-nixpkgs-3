From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to do NFSv4 with restricted exports?
Date: Sun, 20 Mar 2016 21:37:49 +0000
Message-ID: <14090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14090
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the following setup:

```
fileSystems."/export/a" = {
    device = "/mnt/exported_data/a";
      options = "bind";
   };

   fileSystems."/export/b" = {
     device = "/mnt/exported_data/b";
      options = "bind";
   };

services.nfs.server.exports = ''
  /export/a                192.168.3.45(rw,fsid=0,no_subtree_check,root_squash)
  /export/b          192.168.3.45(rw,fsid=0,no_subtree_check,root_squash)
'';
```

However, on a client machine user `b` sees the data in `/mnt/exported_data` and not as desired only the data in `/mnt/exported_data/b`. In short, information (e.g. a file `/mnt/exported_data/test_file`) is shared which shouldn't be.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14090
