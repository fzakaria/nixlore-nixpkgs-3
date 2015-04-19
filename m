From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: heimdal: cannot find pthreads
Date: Sun, 19 Apr 2015 23:00:28 +0000
Message-ID: <7470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7470
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building chromium through nixos-rebuild off of the latest nixpkgs master:

```
/tmp/nix-build-heimdal-1.5.3.drv-0/heimdal-1.5.3/base/.libs/libheimbase.so: undefined reference to `pthread_getspecific'
/tmp/nix-build-heimdal-1.5.3.drv-0/heimdal-1.5.3/base/.libs/libheimbase.so: undefined reference to `pthread_key_create'
/tmp/nix-build-heimdal-1.5.3.drv-0/heimdal-1.5.3/base/.libs/libheimbase.so: undefined reference to `pthread_setspecific'
```

Not sure what changed, I don't see any recent updates to heimdal or pthreads, but I may have missed something.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7470
