From: "dalaing" <dalaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The piwik module has permission errors related to the unix socket it uses.
Date: Fri, 28 Jul 2017 05:29:36 +0000
Message-ID: <27704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27704
X-GitHub-Login: dalaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've worked around #27703 with some manual setup, which I think is OK / not causing this issue.

After that, any attempt to access the piwik virtual host results in a bad gateway error.

The logs for nginx show a permission error of some kind:
```
Jul 28 05:03:02 piwik nginx[1409]: 2017/07/28 05:03:02 [crit] 1434#0: *1 connect() to unix:/run/phpfpm-piwik.sock failed (13: Permission denied) while connecting to upstream, client: 192.168.56.1, server: servername.tld, request: "GET / HTTP/1.1", upstream: "fastcgi://unix:/run/phpfpm-piwik.sock:", host: "servername.tld"
```

### Steps to reproduce

Enable the piwik module and try to connect to the virtual host.

Let me know if I've mangled something / if you want me to try things - I'm keen to get this running.

## Technical details

* System: NixOS 17.03.1606.6bf7904140 (Gorilla)
* Nix version: nix-env (Nix) 1.11.11
* Nixpkgs versions: nixpkgs:"17.03.1606.6bf7904140" unstable:"17.09pre111304.5328102325"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27704
