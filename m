From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error message showed in `nixos-container run`
Date: Fri, 01 Jul 2016 11:01:22 +0000
Message-ID: <16639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16639
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I run `nixos-container run ttt systemctl restart tomcat` when I want to restart `tomcat` service, service IS restarted but some unrelated error is shown. Possibly it shouldn't
### Steps to reproduce

```
$ sudo nixos-container create ttt --config 'services.tomcat.enable = true;'
host IP is 10.233.1.1, container IP is 10.233.1.2
these derivations will be built:
...
$ sudo nixos-container start ttt

$ sudo nixos-container run ttt systemctl restart tomcat
Error creating textual authentication agent: Error opening current controlling terminal for the process (`/dev/tty'): No such device or address (polkit-error-quark, 0)

## Technical details

* System: 16.03.977.1da05df (Emu)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16639
