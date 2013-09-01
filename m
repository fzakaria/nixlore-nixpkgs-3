From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium is not adequately sandboxed on Linux 3.4
Date: Sun, 01 Sep 2013 11:20:31 +0000
Message-ID: <895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/895
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I start chromium, I see this warning:

[57340:57340:0901/111157:ERROR:zygote_host_impl_linux.cc(174)] User namespace sandbox failed to start, running without sandbox! You need at least kernel 3.8.0 with CONFIG_USER_NS enabled in order to use the sandbox without setuid bit.

chrome://sandbox reports:

```
Sandbox Status
SUID Sandbox: No
PID namespaces: No
Network namespaces: No
Seccomp-BPF sandbox: No

You are not adequately sandboxed!
```

I have tried kernels

```
Linux nixos 3.4.56 #1-NixOS SMP Sun Aug 11 10:26:47 UTC 2013 x86_64 GNU/Linux
```

and

```
Linux nixos 3.4.59 #1-NixOS SMP Sun Sep 1 07:45:17 UTC 2013 x86_64 GNU/Linux
```

cc @aszlig

---
GitHub: https://github.com/NixOS/nixpkgs/issues/895
