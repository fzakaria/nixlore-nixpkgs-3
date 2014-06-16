From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: updatedb.conf not customisable (NixOS)
Date: Mon, 16 Jun 2014 04:08:07 +0000
Message-ID: <2961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2961
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It'd be great if we were allowed to customise `updatedb.conf` normally residing in `/etc/updatedb.conf`. Currently `service.locate` runs updatedb with hard-coded options:

```
exec updatedb --localuser=nobody --output=${locatedb} --prunepaths='/tmp /var/tmp /media /run'
```

My specific use-case is to allow `updatedb` to go into my NFS mount points. I'm aware that it's possible to set environment variables.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2961
