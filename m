From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cycle detected in Darwin->Linux cross GCC
Date: Tue, 16 Jun 2020 14:33:07 +0000
Message-ID: <88213.c644804416@nixpkgs.nixlore.dev>
In-Reply-To: <88213@nixpkgs.nixlore.dev>
References: <88213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88213#issuecomment-644804416
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some further tests, this appears to be less a compiler problem, but more a problem of the dynamic linker built as part of `glibc`. The same `hello` binary that asserts when executed as is (`./hello`) works fine when executed with the dynamic linker that comes with my Linux-Nix-installation:

```
michael@kalyke:~ > /nix/store/x3z8hk8jwy06kkvp83jyf4adp6anq4fa-hello-2.10-x86_64-linux/bin/hello
Inconsistency detected by ld.so: get-dynamic-info.h: 146: elf_get_dynamic_info: Assertion `info[DT_RUNPATH] == NULL' failed!
michael@kalyke:~ > /nix/store/bzisrjgcvn6mfcl4wcyky9y3rjaw3smr-glibc-2.30-x86_64-linux/lib/ld-linux-x86-64.so.2 /nix/store/x3z8hk8jwy06kkvp83jyf4adp6anq4fa-hello-2.10-x86_64-linux/bin/hello
Inconsistency detected by ld.so: get-dynamic-info.h: 146: elf_get_dynamic_info: Assertion `info[DT_RUNPATH] == NULL' failed!
michael@kalyke:~ > /nix/store/qvf11lymvw6n8g66xgj1wsm28z1viqdv-glibc-2.30/lib64/ld-linux-x86-64.so.2 /nix/store/x3z8hk8jwy06kkvp83jyf4adp6anq4fa-hello-2.10-x86_64-linux/bin/hello
Hallo, Welt!
```
