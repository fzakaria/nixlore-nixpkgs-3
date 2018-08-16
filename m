From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd: Idempotency problem
Date: Thu, 16 Aug 2018 12:29:42 +0000
Message-ID: <45113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45113
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`systemctl` outputs:
```
<snip>
● fooa.service                   not-found active exited    fooa.service    
● foo.service                     loaded    active exited    foo.service    
<snip>
```
The `fooa.service` was a misspelling. I expect that after a redeployment `systemctl` shows no evidence of `fooa.service`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45113
