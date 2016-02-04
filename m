From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] pythonPackages: new functions to build numpy and scipy
Date: Thu, 04 Feb 2016 20:37:58 +0000
Message-ID: <12826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12826
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of issues occasionally with new versions of Numpy and/or Scipy I propose to have multiple versions of each available. 

This PR includes two new functions to build numpy and scipy packages. Furthermore, because of segmentation faults with openblas 0.2.15, version 0.2.14 is used instead. This is also what upstream tests against. 

The BLAS version that is used by numpy is now shared via `passthru`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12826
base-commit: e5b143a964e3de7f7a4c08f8fe813ae1f9228287
