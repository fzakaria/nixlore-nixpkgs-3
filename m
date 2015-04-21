From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: varnishlog does not work
Date: Tue, 21 Apr 2015 14:42:47 +0000
Message-ID: <7495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7495
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

varnishd itself works fine and stores its runtime data in /var/spool/varnish.

However, the utilities like varnishlog does not do that by default:

```
[root@nixbox32:~]# varnishlog 
Cannot open /nix/store/5h5pxdx1rvimbpranvkq025f3my6d9x8-varnish-3.0.6/var/varnish/nixbox32/_.vsm: No such file or directory

[root@nixbox32:~]# varnishlog  -n /var/spool/varnish
    0 CLI          - Rd ping
    0 CLI          - Wr 200 19 PONG 1429627344 1.0
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7495
