From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.22.0 -> 0.24.0
Date: Fri, 29 Mar 2019 20:21:10 +0000
Message-ID: <58147.c478137028@nixpkgs.nixlore.dev>
In-Reply-To: <58147@nixpkgs.nixlore.dev>
References: <58147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58147#issuecomment-478137028
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update on the situation. It appears that both Hydra and my local `sandbox=true` builds are failing at the same place. The error just manifests itself differently.

Tracing output from Hydra:
```
++ test -z /nix/store/9qyzw01bnla43457iwp6l9r6fbp7gk4y-zulu1.8.0_121-8.20.0.5
++ JAVAC=/nix/store/9qyzw01bnla43457iwp6l9r6fbp7gk4y-zulu1.8.0_121-8.20.0.5/bin/javac
++ [[ -x /nix/store/9qyzw01bnla43457iwp6l9r6fbp7gk4y-zulu1.8.0_121-8.20.0.5/bin/javac ]]
+++ /nix/store/9qyzw01bnla43457iwp6l9r6fbp7gk4y-zulu1.8.0_121-8.20.0.5/bin/javac -version
building of '/nix/store/qqiyp494jprdxbbak4z6w5zg68kbw3vm-bazel-0.24.0.drv' timed out after 600 seconds of silence
error: build of '/nix/store/qqiyp494jprdxbbak4z6w5zg68kbw3vm-bazel-0.24.0.drv' failed
```

Compare that to my failure on Mac:
```
++ test -z /nix/store/9qyzw01bnla43457iwp6l9r6fbp7gk4y-zulu1.8.0_121-8.20.0.5
++ JAVAC=/nix/store/9qyzw01bnla43457iwp6l9r6fbp7gk4y-zulu1.8.0_121-8.20.0.5/bin/javac
++ [[ -x /nix/store/9qyzw01bnla43457iwp6l9r6fbp7gk4y-zulu1.8.0_121-8.20.0.5/bin/javac ]]
+++ /nix/store/9qyzw01bnla43457iwp6l9r6fbp7gk4y-zulu1.8.0_121-8.20.0.5/bin/javac -version
++ JAVAC_VERSION='dyld: Library not loaded: /System/Library/Frameworks/Cocoa.framework/Versions/A/Cocoa
  Referenced from: /nix/store/9qyzw01bnla43457iwp6l9r6fbp7gk4y-zulu1.8.0_121-8.20.0.5/bin/javac
  Reason: no suitable image found.  Did find:
        /System/Library/Frameworks/Cocoa.framework/Versions/A/Cocoa: file system sandbox blocked stat()
        /System/Library/Frameworks/Cocoa.framework/Versions/A/Cocoa: file system sandbox blocked stat()'
+ run_atexit_handlers 134
+ local exit_code=134
```

You can see that both fail when running `javac -version` inside the sandbox. Locally it fails with SIGABRT and on Hydra it just hangs for some reason. I'm guessing that the way that the Hydra sandbox environment is setup for Darwin, means that loading native libraries like this might be blocked at a low-level or the same SIGABRT is happening, but not being propagated to the logs somehow.

Any suggestions @Profpatsch ? We now know what the error is and can reproduce it locally and on Hydra. This is good progress I think.

Any ideas how this ever could have worked in a sandbox?
