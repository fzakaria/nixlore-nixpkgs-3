From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pfstools: build pfsalign (fix #60843)
Date: Sat, 11 May 2019 22:48:31 +0000
Message-ID: <61050.c491549576@nixpkgs.nixlore.dev>
In-Reply-To: <61050@nixpkgs.nixlore.dev>
References: <61050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61050#issuecomment-491549576
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds for me, non-nixos linux x86_64, `pfsalign` appears to execute ok.

FYI it's possible to enable this package for darwin if you switch out the `freeglut` and `libGLU_combined` `buildInputs` like:

```
  ] ++ (if stdenv.isDarwin then (with darwin.apple_sdk.frameworks; [
    OpenGL GLUT
  ]) else [
    libGLU_combined freeglut
  ]);
```

The resulting `pfsview` has the same problems all nix Qt programs have on macos (https://github.com/NixOS/nixpkgs/issues/42893 et al), but other programs appear fine.
