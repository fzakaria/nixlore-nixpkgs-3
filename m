From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Darwin stdenv to work on 10.13 (backport to 17.03)
Date: Fri, 28 Jul 2017 17:55:24 +0000
Message-ID: <27630.c318721241@nixpkgs.nixlore.dev>
In-Reply-To: <27630@nixpkgs.nixlore.dev>
References: <27630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27630#issuecomment-318721241
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes a build failure on older OS X:
```
dyld: Library not loaded: /usr/lib/system/libsystem_symptoms.dylib
  Referenced from: /nix/store/49g980lqdsy92rji8bw3qlj7qk24a82f-bootstrap-tools/lib/libSystem.B.dylib
  Reason: image not found
builder for ‘/nix/store/bk6wy42ylr58cahz0kcv9zxxcz1vmx7l-libresolv-osx-10.11.6.drv’ failed due to signal 5 (Trace/BPT trap: 5)
```
