From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darkice: Fix build with opus and vorbis support
Date: Fri, 23 Oct 2015 12:11:55 +0000
Message-ID: <10557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10557
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configure script requires libogg in both the paths of libopus and libvorbis. Because is isn't true for the libopus and libvorbis derivations in NixOS and patching the configure script is a bit tedious, a temporary environment with libogg, libvorbis & libopus is used.

/cc @ikervagyok

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10557
base-commit: 45c7dd7d98f1466b3d631444f71b441a48ccd54c
