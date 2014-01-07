From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stdenv size regression
Date: Tue, 07 Jan 2014 09:12:13 +0000
Message-ID: <1469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1469
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the stdenv-updates branch, the closure of stdenv is ~90 MB larger than in master, mostly because several packages now have a dependency on bootstrap-tools. This seems to be due to shebang patching:

```
$ grep -r bootstrap-tools /nix/store/gybmdcjz39wbpbaxql8kqyyyfbn4gl5d-gzip-1.6
/nix/store/gybmdcjz39wbpbaxql8kqyyyfbn4gl5d-gzip-1.6/bin/zmore:#!/nix/store/c8lg3m5mr246fvlx6xsrxa0sykv4l9pg-bootstrap-tools/bin/sh
...
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1469
