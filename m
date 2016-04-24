From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: Flit format as alternative to setup.py
Date: Sun, 24 Apr 2016 11:03:30 +0000
Message-ID: <14945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14945
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flit is another method to create wheels and it's intended for small packages. 
https://github.com/takluyver/flit

It's not very common, but it starts being used, with the first relevant package being `entrypoints`, which is a dependency for `nbconvert`, and thus `notebook`, the Jupyter Notebook.

We can install Flit packages by overriding the `buildPhase` to build the wheel using Flit, or instead to just rely on the wheels provided on PyPi.
https://github.com/takluyver/entrypoints/issues/5

Important discussion on Flit and sdist/setup.py:
https://github.com/takluyver/flit/issues/74

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14945
