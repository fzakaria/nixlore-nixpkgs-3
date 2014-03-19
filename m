From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.haskellPlatform does not ghc-pkg check ?
Date: Wed, 19 Mar 2014 22:35:49 +0000
Message-ID: <1987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1987
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[with nixos-13.10, stable channel] 

If I install the haskell platform for my user profile using:

```
nix-env -iA nixos.pkgs.haskellPlatform
```

Then when I try `ghc-pkg check` I have got:

```
 dependency "GLURaw-1.3.0.0-627263de96d07e156cd8167e3c9f76eb" doesn't exist
  dependency "GLUT-2.4.0.0-2c46d0f5c227309ad49184ee6bf71e08" doesn't exist
  dependency "HTTP-4000.2.8-6788f1ac7b252cd9ff5198b0a5e23b83" doesn't exist
  dependency "OpenGL-2.8.0.0-8f8df8b8299a702ebe5c012db1a925ad" doesn't exist
  dependency "OpenGLRaw-1.3.0.0-d2ca2b14bee8516c3722915f732066b8" doesn't exist
  dependency "async-2.0.1.4-d29f6bf65afd0a094e35ee464180fb08" doesn't exist
  dependency "cgi-3001.1.7.5-abef6f22c50700a86fb9d455e53ed771" doesn't exist
  dependency "fgl-5.4.2.4-1de936d1c358d100e2ed7e552ca82329" doesn't exist
  dependency "haskell-src-1.0.1.5-99ca33353f8f26110c8ce727f95cd08d" doesn't exist
  dependency "html-1.0.1.2-1cf694b8a6365e3aea2eb6674da7cda2" doesn't exist
  dependency "parallel-3.2.0.3-6c739108b875f38c2a1660d762abf7d7" doesn't exist
  dependency "regex-base-0.93.2-0be531b5a93237f43bfe70c4053557b3" doesn't exist
  dependency "regex-compat-0.95.1-b476123886f421ea121e1b4a5f528a3a" doesn't exist
  dependency "regex-posix-0.95.2-2a7ff3caa8dc8c6e396f49934bfeabdd" doesn't exist
  dependency "xhtml-3000.2.1-af6c07102e2c4b1e6d1613cfdff5851c" doesn't exist
There are problems in package haskell-platform-2013.2.0.0:

```

I have removed  ~/.cabal  to be sure there is no interference but without success.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1987
