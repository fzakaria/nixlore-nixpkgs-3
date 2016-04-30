From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Popcorn Time is missing runtime dependencies
Date: Sat, 30 Apr 2016 19:20:14 +0000
Message-ID: <15120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15120
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After the latest unstable channel update popcorntime doesn't run anymore: there are missing runtime dependencies. I tried adding every missing dynamic library (from the output of ldd) using patchelf but still the binary won't run. It produces the following output:

```
[10138:0430/193928:ERROR:browser_main_loop.cc(170)] Running without the SUID sandbox! See https://code.google.com/p/chromium/wiki/LinuxSUIDSandboxDevelopment for more information on developing with the sandbox on.
[18135:0430/211734:FATAL:udev_loader.cc(36)] Check failed: false. 
[1]    18135 abort      ./result/bin/popcorntime
ATTENTION: default value of option force_s3tc_enable overridden by environment.                                    
[18153:0430/211734:WARNING:file_descriptor_set_posix.cc(30)] FileDescriptorSet destroyed with unconsumed descriptors: 0/1

```

I tried linking `libudev` and also creating a symlink of the `libudev.so` but still persist.
@bobvanderlinden can you give me a hand here?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15120
