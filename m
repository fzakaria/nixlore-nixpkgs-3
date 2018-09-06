From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx module: missing resolve option
Date: Thu, 06 Sep 2018 12:14:04 +0000
Message-ID: <46147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46147
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`server example.com resolve;`  is valid configuration syntax. The module however does not allow such options (other than `valid`). 

```
http {
    resolver 10.0.0.1;

    upstream u {
        zone ...;
        ...
        server example.com resolve;
    }
}
```

It should be possible to influence the configuration such that "resolve" can be specified.


## Technical details

Applies to `master` and `18.03`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46147
