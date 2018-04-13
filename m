From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen-4.8: fix qemu-xen build error in memfd.c
Date: Fri, 13 Apr 2018 20:13:06 +0000
Message-ID: <38917.c381248889@nixpkgs.nixlore.dev>
In-Reply-To: <38917@nixpkgs.nixlore.dev>
References: <38917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38917#issuecomment-381248889
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the build log there are still a couple of errors, like
```
...
/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash: /build/xen-4.8.3/tools/../tools/qemu-xen/scripts/tracetool.py: /usr/bin/env: bad interpreter: No such file or directory
/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash: /build/xen-4.8.3/tools/../tools/qemu-xen/scripts/tracetool.py: /usr/bin/env: bad interpreter: No such file or directory
...
make[7]: Entering directory '/build/xen-4.8.3/tools/firmware/etherboot/ipxe/src'
/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash: /bin/echo: No such file or directory
```

I first followed those leads, but with the patch, the build came through, so I assume those have been there before.
