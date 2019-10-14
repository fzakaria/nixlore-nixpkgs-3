From: "nmattia" <nmattia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libressl: pkg-config file has incorrect libdir
Date: Mon, 14 Oct 2019 08:58:21 +0000
Message-ID: <71107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71107
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The `pkg-config` files of libressl have an incorrect `libdir` which means that libressl libraries cannot be found when using `pkg-config --libs ssl`

**To Reproduce**

```
$ cat $(nix-build -A libressl.dev --argstr system x86_64-linux)/lib/pkgconfig/libssl.pc | head -n 5
#libssl pkg-config source file

prefix=/nix/store/n88xs31kc58m0j3sn6zxn1mz7a2pp5i2-libressl-2.9.2
exec_prefix=${prefix}
libdir=${exec_prefix}//nix/store/n88xs31kc58m0j3sn6zxn1mz7a2pp5i2-libressl-2.9.2/lib
```

note how `libdir` will expand to `/nix/store/n88xs31kc58m0j3sn6zxn1mz7a2pp5i2-libressl-2.9.2//nix/store/n88xs31kc58m0j3sn6zxn1mz7a2pp5i2-libressl-2.9.2/lib` whereas it should be `/nix/store/n88xs31kc58m0j3sn6zxn1mz7a2pp5i2-libressl-2.9.2/lib`.


CC @thoughtpolice @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71107
