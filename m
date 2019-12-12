From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.tensorflow-build.x86_64-darwin is failing on the Hydra
Date: Thu, 12 Dec 2019 05:04:28 +0000
Message-ID: <75550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75550
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tensorflow` used to be broken on darwin because it was using `tensorflow-bin` that is currently stuck on incompatible v1.14.0 (#73703). In #74334 I fixed `tensorflow-build` and switched `tensorflow` to use it. That builds just fine on my machine, however, it failed on the Hydra:
https://hydra.nixos.org/job/nixpkgs/trunk/python37Packages.tensorflow.x86_64-darwin
I suspected an impurity and tried to play with sandboxing, but still could not reproduce the issue.
Any ideas what might be going on?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75550
