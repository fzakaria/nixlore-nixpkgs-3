From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] opensmtpd: 5.4.5p1 -> 5.7.1p1
Date: Sun, 20 Sep 2015 09:02:54 +0000
Message-ID: <9955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9955
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenSMTPD now supports external filters, which are distributed in a separate `opensmtpd-extras` package, and usually installed as binaries in `/usr/libexec/opensmtpd/filter-*`.  However they don't work with our package yet since [OpenSMTPD looks for them in `/nix/store/*-opensmtpd-5.7.1p1/libexec/opensmtpd/`](https://github.com/OpenSMTPD/OpenSMTPD/blob/master/smtpd/parse.y#L2532), where you can't install them:

```
    if (asprintf(&path, "%s/filter-%s", PATH_LIBEXEC, prog) == -1) {
```

Any ideas on how to fix that?  Look in `/run/current-system/sw/libexec`?  Add an environment variable?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9955
base-commit: 4902ec1c7862a38a6a5eebb686f04ea463ad353b
