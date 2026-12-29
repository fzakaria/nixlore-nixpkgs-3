From: "ostrolucky" <ostrolucky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: inadyn 2.13.0 with Nettle 4.0 (nettle/sha.h not found)
Date: Tue, 29 Dec 2026 09:28:40 +0000
Message-ID: <608853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608853
X-GitHub-Login: ostrolucky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description
On NixOS (`x86_64-linux`), `inadyn` 2.13.0 fails to compile with the GnuTLS backend and Nettle 4.0 during a system rebuild.

### Reproduction
Build the unmodified package on `x86_64-linux` at the affected Nixpkgs revision:
```sh
nix build -L github:NixOS/nixpkgs/08188e72276848880a783b2a36619fe3766f3173#inadyn
```
Expected: the package builds. Instead, compilation stops in `src/gnutls_hash.c`:
```text
fatal error: nettle/sha.h: No such file or directory
```
### Tested workaround
Nettle 4 removed the umbrella header and the length argument to the digest functions. I applied these changes to `src/gnutls_hash.c` in a local overlay for Nettle >= 4.0:
```diff
-#include <nettle/sha.h>
+#include <nettle/sha1.h>

-    md5_digest(&ctx, MD5_DIGEST_SIZE, output);
+    md5_digest(&ctx, output);

-    sha1_digest(&ctx, SHA1_DIGEST_SIZE, output);
+    sha1_digest(&ctx, output);
```
The patched package built successfully and `inadyn --version` reported `2.13.0`. I did not test live DNS updates.

[Upstream is archived](https://github.com/troglobit/inadyn#project-archived), so could we carry a compatibility patch in [Nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/in/inadyn/package.nix)?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/608853
