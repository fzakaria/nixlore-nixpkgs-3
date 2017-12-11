From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma: libQt5Qml segfault at startup
Date: Mon, 11 Dec 2017 20:18:14 +0000
Message-ID: <32577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32577
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
[  31.062620] QQmlThread[1225]: segfault at 0 ip 00007fe3449e13ea sp 00007fe32acb5ea0 error 4 in libQt5Qml.so.5.9.1[7fe3448d4000+3e0000]
```

### Steps to reproduce
On Linux 4.14.2, NixOS, 18.03.git.8bc0bf6 specify 
`services.xserver.desktopManager.plasma5.enable = true;`

The 5.9.1 version shouldn't be used in this case. It should be using at least 5.10.x.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32577
