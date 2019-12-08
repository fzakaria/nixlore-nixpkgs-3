From: "codygman" <codygman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: option request: services.baloo.enable
Date: Sun, 08 Dec 2019 23:13:07 +0000
Message-ID: <63489.c563007599@nixpkgs.nixlore.dev>
In-Reply-To: <63489@nixpkgs.nixlore.dev>
References: <63489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63489#issuecomment-563007599
X-GitHub-Login: codygman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I just found this after seeing in syslog that baloo is constantly running:

```
Dec 08 17:10:15 nixos xsession[27723]: "/home/cody/emacs-config/straight/repos/org/lisp/ob-haskell.el" id seems to have changed. Perhaps baloo was not running, and this file was deleted + re-created
Dec 08 17:10:15 nixos xsession[27723]: mdb.c:2127: Assertion 'rc == 0' failed in mdb_page_dirty()
Dec 08 17:10:15 nixos systemd[1]: Started Process Core Dump (PID 31064/UID 0).
Dec 08 17:10:15 nixos systemd-coredump[31065]: Process 31056 (.baloo_file_ext) of user 1000 dumped core.
Dec 08 17:10:15 nixos systemd[1]: systemd-coredump@4284-31064-0.service: Succeeded.
Dec 08 17:10:15 nixos xsession[27723]: "/home/cody/emacs-config/straight/repos/org/lisp/ob-haskell.el" id seems to have changed. Perhaps baloo was not running, and this file was deleted + re-created
Dec 08 17:10:15 nixos xsession[27723]: mdb.c:2127: Assertion 'rc == 0' failed in mdb_page_dirty()
Dec 08 17:10:15 nixos systemd[1]: Started Process Core Dump (PID 31074/UID 0).
```

It's also constantly using 4% of my cpu.
