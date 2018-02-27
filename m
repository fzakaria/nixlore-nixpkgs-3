From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] a52dec: add -fPIC to CFLAGS
Date: Tue, 27 Feb 2018 19:17:10 +0000
Message-ID: <35895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35895
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without -fPIC gst-plugins.ugly fails to compile. The problem
is that a52dec builds a static library. This library is then used
to create a gstreamer-plugin .so. The linking fails if a52dec is
compiled without -fPIC.

This problem manifests itself only when hardening is disabled.
As when hardening is enabled -fPIC is added automatically.

###### Things done

Tested on 17.09. I haven't built it on master.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35895
base-commit: dfc5d7835d6e248d3cc83430da941277ae5cabaa
