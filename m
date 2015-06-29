From: "gitfoxi" <gitfoxi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Evil regex in pkgs/build-support/fetchurl/write-mirror-list.sh
Date: Mon, 29 Jun 2015 16:28:48 +0000
Message-ID: <8561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8561
X-GitHub-Login: gitfoxi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This line breaks my bootstrap on alpine linux:

```
grep '^[a-zA-Z]\+=.*://' > $out
```

This works. Tested on alpine and ubutnu:

```
egrep '^[a-zA-Z]+=.*://' > $out
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8561
