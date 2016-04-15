From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mongodb: forget references to build inputs
Date: Fri, 15 Apr 2016 17:13:48 +0000
Message-ID: <14731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14731
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MongoDB keeps track of its build parameters, which tricks nix into
keeping dependencies to build inputs in the final output.

This is quite bad in the case of boost-dev, which are quite big (120MiB) and
completely unneeded by the runtime.

To fix this, I removed the build flags from buildInfo data.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14731
base-commit: e5d00a28dd77b1a42b6d1d1da3adeb83f7a47638
