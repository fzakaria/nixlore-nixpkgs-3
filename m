From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] Force no undefined symbols in shared libraries by default
Date: Sat, 02 Apr 2016 07:47:54 +0000
Message-ID: <14379.c204668263@nixpkgs.nixlore.dev>
In-Reply-To: <14379@nixpkgs.nixlore.dev>
References: <14379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14379#issuecomment-204668263
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's because it reported undefined symbols in our current bootstrap tools and failed to link. Just reran this:

```
/nix/store/vnyj8bffp8gdq8nsah8r9rhbyq96ynv8-bootstrap-tools/lib/libc.so.6: undefined reference to `_dl_argv@GLIBC_PRIVATE'
/nix/store/vnyj8bffp8gdq8nsah8r9rhbyq96ynv8-bootstrap-tools/lib/libc.so.6: undefined reference to `_dl_find_dso_for_object@GLIBC_PRIVATE'
/nix/store/vnyj8bffp8gdq8nsah8r9rhbyq96ynv8-bootstrap-tools/lib/libc.so.6: undefined reference to `__libc_enable_secure@GLIBC_PRIVATE'
/nix/store/dpaig38lbs1w70c3k7ix9881xscys331-bootstrap-glibc/lib/libdl.so: undefined reference to `_dl_rtld_di_serinfo@GLIBC_PRIVATE'
/nix/store/dpaig38lbs1w70c3k7ix9881xscys331-bootstrap-glibc/lib/libdl.so: undefined reference to `_rtld_global@GLIBC_PRIVATE'
/nix/store/vnyj8bffp8gdq8nsah8r9rhbyq96ynv8-bootstrap-tools/lib/libc.so.6: undefined reference to `__tls_get_addr@GLIBC_2.3'
/nix/store/dpaig38lbs1w70c3k7ix9881xscys331-bootstrap-glibc/lib/libdl.so: undefined reference to `_rtld_global_ro@GLIBC_PRIVATE'
```
