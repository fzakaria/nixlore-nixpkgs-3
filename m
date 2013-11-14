From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bazaar doesn't work (cannot find SSL CA certificates)
Date: Thu, 14 Nov 2013 21:06:33 +0000
Message-ID: <1216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1216
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried bzr on NixOS today:

```
$ nix-env -i bazaar
installing `bazaar-2.5.1'
building path(s) `/nix/store/00cxm9297mslpzgal1mhqly4idjhywss-user-environment'
created 1044 symlinks in user environment

$ bzr checkout lp:kicad kicad.bzr
Value "/etc/ssl/certs/ca-certificates.crt" is not valid for "ssl.ca_certs"
No valid trusted SSL CA certificates file set. See 'bzr help ssl.ca_certs' for more information on setting trusted CAs.

See `bzr help ssl.ca_certs` for how to specify trusted CAcertificates.
Pass -Ossl.cert_reqs=none to disable certificate verification entirely.

bzr: ERROR: _ssl.c:331: No root certificates specified for verification of other-side certificates.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1216
