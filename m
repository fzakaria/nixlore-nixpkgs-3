From: "dmalikov" <dmalikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix-env -iA nixpkgs.hello` fails with `File name too long` error on Darwin
Date: Fri, 02 Oct 2015 19:54:36 +0000
Message-ID: <10188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10188
X-GitHub-Login: dmalikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
>> nix-env -iA nixpkgs.hello
installing ‘hello-2.10’
...
building path(s) ‘/nix/store/j2pznrp1s8vzjfjg12f9iqjriv7i7287-architecture-265’
unpacking sources
unpacking source archive /nix/store/6biigblkl6k2klgkqwsf0r9v3yb14301-architecture-265.tar.gz
source root is architecture-265
installing
...
post-installation fixup
gzipping man pages in /nix/store/japcp50p0r6qh8vn4cffgmbi3jrvvd4q-cpio-2.12
stripping (with flags -S) in /nix/store/japcp50p0r6qh8vn4cffgmbi3jrvvd4q-cpio-2.12/bin
error (ignored): getting status of ‘/private/var/folders/4z/wrr232f910s5lk_j2zmn3y1m0000gn/T/nix-build-cpio-2.12.drv-0/cpio-2.12/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---’: File name too long
error: getting status of ‘/private/var/folders/4z/wrr232f910s5lk_j2zmn3y1m0000gn/T/nix-build-cpio-2.12.drv-0/cpio-2.12/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---/confdir-14B---’: File name too long
```

Full log: http://lpaste.net/raw/7923154109140566016
Latest nixpkgs revision: 423613129505299ee0779863cd759c0afb31ce24

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10188
