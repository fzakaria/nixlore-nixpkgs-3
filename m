From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mesa: fix dlopen'ing libGL*
Date: Sun, 13 Apr 2014 19:57:56 +0000
Message-ID: <2242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2242
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libGL\* libraries with full soname were missing from the drivers output,
which is what gets linked in /run/opengl-driver. This broke SDL, for example.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2242
base-commit: f4cc9c29c756681177cb694916b61158ec59642c
