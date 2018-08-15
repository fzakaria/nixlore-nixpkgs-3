From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx module: misconfiguration
Date: Wed, 15 Aug 2018 16:57:15 +0000
Message-ID: <45074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45074
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

nginx documentation specifies:
```
keepalive_timeout 75s;
```

as a valid configuration. 

However, the module in master specifies
```
keepalive_timeout 65;
```

Note there is no "s". AFAIK, without the "s" it's undefined behaviour and in all cases it's less documented. Please add the letter "s".  

Applicable to master and 18.03.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45074
