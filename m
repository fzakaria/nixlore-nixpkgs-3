From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Set zip_safe to false for python to avoid: "ZIP does not support timestamps before 1980"
Date: Sun, 20 Jan 2013 10:21:41 +0000
Message-ID: <270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand correctly, adding the following to distutils.cfg should stop easy_install from trying to zip eggs, which inevitably leads to the error: "ZIP does not support timestamps before 1980":

```
[easy_install]
zip_ok = 0
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270
