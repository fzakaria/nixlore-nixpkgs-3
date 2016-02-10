From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP: python setuptools: 19.4 -> 20.0, use setuptools shim
Date: Wed, 10 Feb 2016 11:00:10 +0000
Message-ID: <12918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12918
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update setuptools to latest version.
- Use upstream shim, remove our own.

cc @domenkozar 

Progress: https://headcounter.org/hydra/eval/309112

New failing tests:
- funcsigs 2.7 and PyPy: https://headcounter.org/hydra/build/924504 . This one causes basically all other failures. [Issue at setuptools](https://bitbucket.org/pypa/setuptools/issues/493/setuptools-upgrade-breaks-funcsigs-test)
- zope_schema: https://headcounter.org/hydra/build/923948/nixlog/1/raw
- zconfig: https://headcounter.org/hydra/build/924642/nixlog/1/raw
- vobject: https://headcounter.org/hydra/build/927087/nixlog/1/raw

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12918
base-commit: e8923794723781e775433d444b77cac464b1ffa2
