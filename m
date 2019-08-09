From: "markusscherer" <markusscherer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: idea-ultimate: libasyncProfiler.so cannot find libstdc++.so.6
Date: Fri, 09 Aug 2019 13:18:21 +0000
Message-ID: <66384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66384
X-GitHub-Login: markusscherer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When trying to profile a Java program in Intellij IDEA Ultimate, the execution stop with

~~~
Error occurred during initialization of VM
Could not find agent library /tmp/libasyncProfiler.so in absolute path, with error: libstdc++.so.6: cannot open shared object file: No such file or directory
~~~

**To Reproduce**
Steps to reproduce the behavior:
1. Open/Create a Java project with an executable class in IntelliJ IDEA Ultimate
2. In 2019.1: Enable experimental profiler support as described [here](https://www.jetbrains.com/help/idea/cpu-profiler.html)
   In 2019.2: Profiler support should already be available
3. Run the project with profiling.

**Expected behavior**
The program executes an the profiler view is available.

**Additional context**
It seems that IDEA is copying the libasyncProfiler.so from somewhere to /tmp/ which may make it difficult to patch. You can work around the error by setting LD_LIBRARY_PATH to /nix/store/95i38z61425xrci8h178blwff88p0a4h-gcc-7.3.0-lib/lib/ in the environment variables of the profiled "Run/Debug Configuration". Starting `idea-ultimate` with LD_LIBRARY_PATH set does not help

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
~~~
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.40, NixOS, 19.03.172500.aade6ded796 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172500.aade6ded796"`
 - channels(markus): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
~~~

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: idea-ultimate
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66384
