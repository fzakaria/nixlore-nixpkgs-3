From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gcc-wrapper: add 'cpp' wrapper
Date: Sun, 23 Feb 2014 21:16:51 +0000
Message-ID: <1820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1820
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gcc-wrapper doesn't wrap 'cpp'. This breaks some software (such as Buildroot) because the 'cpp' they get come from the non-wrapped gcc package which doesn't know about any standard include paths.

I also added wrapping for cross-'cpp', but I didn't test it. It's "identical" to the native 'cpp' wrapping, so I expect it to work.

WARNING: massive rebuilds.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1820
base-commit: 5729457d50350fae4c2a0426e7e7574cc6a2b5d4
