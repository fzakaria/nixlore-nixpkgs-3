From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchurl/fetchzip fails based on file extension?
Date: Wed, 24 Apr 2019 12:23:17 +0000
Message-ID: <60157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60157
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
with import <nixpkgs> {};
stdenv.mkDerivation {
   name = "test";
   src = fetchzip {
      name = "cs2d.zip";
      url = "http://www.unrealsoftware.de/get.php?get=cs2d_1008_win.zip&p=1&cid=1266";
      sha256 = "1g66635m8zfsxdmg95c1xz72s6pam9w1myrjwk4dnw697dhpir1p";
      };
}
```
fails with
```
trying http://www.unrealsoftware.de/get.php?get=cs2d_1008_win.zip&p=1&cid=1266
unpacking source archive /build/get.php?get=cs2d_1008_win.zip&p=1&cid=1266
do not know how to unpack source archive /build/get.php?get=cs2d_1008_win.zip&p=1&cid=1266
```
Also my understanding is maybe the result should be renamed to the `name` attribute?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60157
