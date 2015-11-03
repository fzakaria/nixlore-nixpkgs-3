From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium fails on CentOS
Date: Tue, 03 Nov 2015 17:17:23 +0000
Message-ID: <10809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10809
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a CentOS 6.7 system, I've installed the Nix package manager according [the appropriate documentation](http://nixos.org/nix/manual/#chap-installation), i.e. I executed `bash <(curl https://nixos.org/nix/install)`. This is a single-user installation.

The first package I installed was chromium. However, upon trying to launch chromium, I get this error:
```
[4140:4140:1103/111112:FATAL:setuid_sandbox_host.cc(158)] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that /nix/store/13psa5rxjsdxk1ghnkf5q9n25985v7ly-chromium-45.0.2454.101/libexec/chromium/chrome-sandbox is owned by root and has mode 4755.
Aborted (core dumped)
```
Of course, since this is a single-user installation, that file is owned by me rather than root. Doesn't look to be in the correct mode, either:
```
$ ls -l /nix/store/13psa5rxjsdxk1ghnkf5q9n25985v7ly-chromium-45.0.2454.101/libexec/chromium/chrome-sandbox 
-r-xr-xr-x 1 me mygroup 22947 Dec 31  1969 /nix/store/13psa5rxjsdxk1ghnkf5q9n25985v7ly-chromium-45.0.2454.101/libexec/chromium/chrome-sandbox
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10809
