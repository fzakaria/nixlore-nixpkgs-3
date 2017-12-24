From: "telent" <telent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "ar: command not found" in cross-compiling glibc-2.26-75-armv6l-unknown-linux-gnueabihf-armv6l-unknown-linux-gnueabihf
Date: Sun, 24 Dec 2017 01:15:45 +0000
Message-ID: <33023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33023
X-GitHub-Login: telent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When cross-building anything (e.g. GNU Hello) it stops with the message

```
/nix/store/65l6hr8snf4v823f974k97jc65i7bhvf-bash-4.4-p12/bin/bash: ar: command not found            
make[2]: *** [Makefile:135: /tmp/nix-build-glibc-2.26-75-armv6l-unknown-linux-gnueabihf-armv6l-unknown-linux-gnueabihf.drv-0/build/sunrpc/librpc_compat_pic.a] Error 127            
make[2]: *** Waiting for unfinished jobs....                                    
make[2]: Leaving directory '/tmp/nix-build-glibc-2.26-75-armv6l-unknown-linux-gnueabihf-armv6l-unknown-linux-gnueabihf.drv-0/glibc-2.26/sunrpc'                 
make[1]: *** [Makefile:215: sunrpc/subdir_lib] Error 2                          
make[1]: Leaving directory '/tmp/nix-build-glibc-2.26-75-armv6l-unknown-linux-gnueabihf-armv6l-unknown-linux-gnueabihf.drv-0/glibc-2.26'                        
make: *** [Makefile:9: all] Error 2     
note: keeping build directory ‘/tmp/nix-build-glibc-2.26-75-armv6l-unknown-linux-gnueabihf-armv6l-unknown-linux-gnueabihf.drv-0’                                
builder for ‘/nix/store/dzjfk7nklc4hbvwc7nq8jkghdz8y3q5x-glibc-2.26-75-armv6l-unknown-linux-gnueabihf-armv6l-unknown-linux-gnueabihf.drv’ failed with exit code 2                   
cannot build derivation ‘/nix/store/svl5d7mnfw08iif7mvw3qmdw8mdj6ygi-armv6l-unknown-linux-gnueabihf-gcc-cross-wrapper-6.4.0-armv6l-unknown-linux-gnueabihf-stage-final.drv’: 1 dependencies couldn't be built                                   
cannot build derivation ‘/nix/store/5x9lzs3d8gc29za2xc80ckls9ab4nfjv-stdenv.drv’: 1 dependencies couldn't be built      
cannot build derivation ‘/nix/store/xfaldyq4zn097p8vypp77dj80f4v4v2r-hello-2.10-
armv6l-unknown-linux-gnueabihf.drv’: 1 dependencies couldn't be built           

```

### Steps to reproduce

Checkout nixpkgs master (or any version since 8e557ed2)  and add this file to the top-level nixpkgs directory

```
$ cat foo.nix
let armHost =  import ./default.nix {
       crossSystem = (import ./lib ).systems.examples.raspberryPi;
    };
    dontCheck = p : s : s.lib.overrideDerivation p (a: {
      doCheck = false ;
    });
in rec {
  armHello = dontCheck armHost.pkgs.hello armHost;
}
```

Now run `nix-build ./foo.nix -A armHello` and watch it fail


## Technical details

I've done a bit of poking around and in all honesty I'm not sure if the problem is with the packaging or the upstream (or me, even).  `AR` is set correctly in the shell environment:

```
[dan@loaclhost:/tmp/nix-build-glibc-2.26-75-armv6l-unknown-linux-gnueabihf-armv6l-unknown-linux-gnueabihf.drv-1]$ ( . env-vars && echo $AR )
armv6l-unknown-linux-gnueabihf-ar
```

but something in the glibc Makefile maze overrides it

```
[dan@loaclhost:/tmp/nix-build-glibc-2.26-75-armv6l-unknown-linux-gnueabihf-armv6l-unknown-linux-gnueabihf.drv-1/build]$ grep AR config.make 
AR = ar
```

I suspect (though am not 100%, it was quite late at night) that glibc may have been using the build `ar` instead of the host `ar` for a long time but only recently has it disappeared from the path.

## Affected versions

* `git bisect` says this behaviour was introduced in 8e557ed2c58e6ce48a8d05dbc57ef84e98b4cecd "bintools-wrapper: Init"
* it still exists in 857a71cbc51017ad660316f860a6fccf1a700c67
* `nix-build (Nix) 1.11.13`

> Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
[dan@loaclhost:~/src/nixwrt-bisecting]$ nix-shell -p nix-info --run "nix-info -m"
error: undefined variable ‘nix-info’ at (string):1:66
(use ‘--show-trace’ to show detailed location information)
```
?

My understanding  of the Nix cross-compilation environment is frankly a bit weak and I might of course just be Doing It All Wrong - any advice to that effect would also be gratefully received.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33023
