From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openssl 1.1: default CA store
Date: Mon, 21 Jan 2019 20:00:19 +0000
Message-ID: <54437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54437
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't seem to have a sane default in openssl 1.1.  Example:
```
$ ./result-bin/bin/openssl s_client -connect nixos.org:443
CONNECTED(00000003)
depth=1 C = US, O = Let's Encrypt, CN = Let's Encrypt Authority X3
verify error:num=20:unable to get local issuer certificate
--- [...]
```
Compare to openssl 1.0.2 (default ATM):
```
$ ./result-bin/bin/openssl s_client -connect nixos.org:443
CONNECTED(00000003)
depth=2 O = Digital Signature Trust Co., CN = DST Root CA X3
verify return:1
depth=1 C = US, O = Let's Encrypt, CN = Let's Encrypt Authority X3
verify return:1
depth=0 CN = www.nixos.org
verify return:1
--- [...]
```

The problem also propagates to `curl` (and probably elsewhere).  Of course, the CA path can be overridden via parameters and/or env vars, but we do need a sane default, too.  With 1.0.2 we apply `./1.0.2/use-etc-ssl-certs{,-darwin}.patch` to get `/etc/ssl/certs/ca-certificates.crt` default, whereas with 1.1 I can't see any similar change.  I haven't dug deep so far.

@globin: I guess you won't remember why you "dropped" the patch in b6dabe3df058?  EDIT: I see the patched file has moved in upstream source tree.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54437
