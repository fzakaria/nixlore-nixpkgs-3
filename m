From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entr: init at 3.2
Date: Tue, 28 Jul 2015 07:38:30 +0000
Message-ID: <8937.c125484413@nixpkgs.nixlore.dev>
In-Reply-To: <8937@nixpkgs.nixlore.dev>
References: <8937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8937#issuecomment-125484413
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. sorry. Fails here (linux-x86_64):

```
building path(s) ‘/nix/store/lq93nzy70g3skvhsxy28waymg7wiv1gp-entr-3.2’
unpacking sources
unpacking source archive /nix/store/3lk99wl6jakdva24c8h5lrd1vsycxfhd-entr-3.2.tar.gz
source root is eradman-entr-c20e34ec153a
patching sources
configuring
configure flags:  
cp ./Makefile.linux Makefile
building
make flags: SHELL=/nix/store/zmd4jk4db5lgxb8l93mhkvr3x92g2sx2-bash-4.3-p39/bin/bash    
gcc  -D_GNU_SOURCE -D_LINUX_PORT -Imissing missing/strlcpy.c missing/kqueue_inotify.c entr.c -o entr 
running tests
check flags: SHELL=/nix/store/zmd4jk4db5lgxb8l93mhkvr3x92g2sx2-bash-4.3-p39/bin/bash    
gcc  -D_GNU_SOURCE -D_LINUX_PORT -Imissing missing/strlcpy.c missing/kqueue_inotify.c entr_spec.c -o entr_spec 
/nix/store/zmd4jk4db5lgxb8l93mhkvr3x92g2sx2-bash-4.3-p39/bin/bash: /bin/echo: No such file or directory
Makefile.bsd:7: recipe for target 'test' failed
make: *** [test] Error 127
builder for ‘/nix/store/ig9fnxlakalh0xs3ziid52w89s15rs4c-entr-3.2.drv’ failed with exit code 2
error: build of ‘/nix/store/ig9fnxlakalh0xs3ziid52w89s15rs4c-entr-3.2.drv’ failed
```

Using `substituteInPlace Makefile.bsd --replace /bin/echo echo` in a `postPatch` phase is usually the way to fix this.

Could you also:
- Try using `installFlags = "PREFIX=$(out)";` instead of `preInstall = ''export...`?
- Squash all commits into one?

Much obliged!
