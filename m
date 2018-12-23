From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.7-pyliblo-0.9.2 fails to compile
Date: Sun, 23 Dec 2018 15:37:10 +0000
Message-ID: <52727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52727
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/nix/store/yxiqcxi4ml1k7v7yxsfcwarji2w551bc-python3-3.7.1/include/python3.7m -c src/liblo.c -o build/temp.linux-x86_64-3.7/src/liblo.o -fno-strict-aliasing -Werror-implicit-function-declaration -Wfatal-errors
copying path '/nix/store/cs3f6my4p8nlx1j16hc0hxssf70zgzha-qtquickcontrols-5.11.1-dev' from 'https://cache.nixos.org'...
src/liblo.c: In function '__Pyx_GetException':
src/liblo.c:13885:24: error: 'PyThreadState {aka struct _ts}' has no member named 'exc_type'; did you mean 'curexc_type'?
     tmp_type = tstate->exc_type;
                        ^~~~~~~~
                        curexc_type
compilation terminated due to -Wfatal-errors.
error: command 'gcc' failed with exit status 1
builder for '/nix/store/izjzlc273wqvh2fz1zvdwx91jx41xdr9-python3.7-pyliblo-0.9.2.drv' failed with exit code 1
```

Output of `nix-shell`:

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.88, NixOS, 19.03pre162671.44b02b52ea6 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre162671.44b02b52ea6, nixpkgs-19.03pre161900.61c3169a0e1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52727
