From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcc fails to build non-deterministically
Date: Wed, 12 Aug 2015 04:30:00 +0000
Message-ID: <9212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9212
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See e.g. http://hydra.nixos.org/build/24406532. The problem is most likely on master already, only we were lucky there (and unlucky with gfortran 784025c747) . I can sometimes reproduce it; it seems a parallel-make problem, so the probability of failure is likely to grow with the number of real threads available.

Any idea what to do about this? I don't like disabling parallel make for our `stdenv.cc`, as it terribly slows down testing some kinds of mass-rebuild changes.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9212
