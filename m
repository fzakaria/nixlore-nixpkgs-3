From: "vitiral" <vitiral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix Pill 8.1 fails with "ar: Command not found"
Date: Sun, 25 Feb 2018 19:06:39 +0000
Message-ID: <35572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35572
X-GitHub-Login: vitiral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When running the [Nix pill 8.1](https://nixos.org/nixos/nix-pills/generic-builders.html#idm140737316239248)

```
$ nix-build hello.nix

... lots of build output

if test "hello" = "gettext-tools"; then \                                                                                                                                                                         
  /nix/store/cb3slv3szhp46xkrczqw7mscy5mnk64l-coreutils-8.29/bin/mkdir -p /nix/store/b7s7l1i5vv5mw3kmbx5jsjzdfc28q01c-hello/share/gettext/po; \
  for file in Makefile.in.in remove-potcdate.sin quot.sed boldquot.sed en@quot.header en@boldquot.header insert-header.sin Rules-quot   Makevars.template; do \
    /nix/store/cb3slv3szhp46xkrczqw7mscy5mnk64l-coreutils-8.29/bin/install -c -m 644 ./$file \
                    /nix/store/b7s7l1i5vv5mw3kmbx5jsjzdfc28q01c-hello/share/gettext/po/$file; \
  done; \
  for file in Makevars; do \
    rm -f /nix/store/b7s7l1i5vv5mw3kmbx5jsjzdfc28q01c-hello/share/gettext/po/$file; \
  done; \
else \
  : ; \
fi
make[2]: Leaving directory '/tmp/nix-build-hello.drv-0/hello-2.10/po'                                                                                                                                             
make[2]: Entering directory '/tmp/nix-build-hello.drv-0/hello-2.10'                                                                                                                                               
rm -f lib/libhello.a                                                                                                                                                                                              
ar cru lib/libhello.a lib/c-ctype.o lib/c-strcasecmp.o lib/c-strncasecmp.o lib/close-stream.o lib/closeout.o lib/dirname.o lib/basename.o lib/dirname-lgpl.o lib/basename-lgpl.o lib/stripslash.o lib/exitfail.o lib/localcharset.o lib/progname.o lib/quotearg.o lib/strnlen1.o lib/unistd.o lib/wctype-h.o lib/xmalloc.o lib/xalloc-die.o lib/xstrndup.o 
make[2]: ar: Command not found                                                                                                                                                                                    
make[2]: *** [Makefile:1550: lib/libhello.a] Error 127                                                                                                                                                            
make[2]: Leaving directory '/tmp/nix-build-hello.drv-0/hello-2.10'
make[1]: *** [Makefile:1878: install-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-hello.drv-0/hello-2.10'
make: *** [Makefile:2371: install] Error 2                                                                                                                                                                        
builder for ‘/nix/store/d56h8brrfk0him1x46n0zcafs6ygc5zg-hello.drv’ failed with exit code 2                                                                                                                       
error: build of ‘/nix/store/d56h8brrfk0him1x46n0zcafs6ygc5zg-hello.drv’ failed                                                                                                                                    
```

### Steps to reproduce
See above

## Technical details

```
$ nix-shell -p nix-info --run "nix-info -m"                                                                                                                
 - system: `"x86_64-linux"`                                                                                                                                                                                       
 - host os: `Linux 4.14.20, NixOS, 18.03pre129076.831ef4756e3 (Impala)`                                                                                                                                           
 - multi-user?: `yes`                                                                                                                                                                                             
 - sandbox: `no`                                                                                                                                                                                                  
 - version: `nix-env (Nix) 1.11.16`                                                                                                                                                                               
 - channels(root): `"nixos-18.03pre129076.831ef4756e3"`                                                                                                                                                           
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35572
