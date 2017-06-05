From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: run tests in separate derivation
Date: Mon, 05 Jun 2017 13:18:54 +0000
Message-ID: <26400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26400
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently we run tests directly after a package has been build. Unfortunately, we need to disable tests regularly to avoid circular dependencies caused by test dependencies. 

Running tests in a separate derivation would:
- allow us to test all packages because circular dependencies are no longer a issue;
- reduce build time of the actual packages because tests are ran outside of them;
- add a bit of overhead because there's now two derivations per package;
- allow actual integration testing, because we would build a new env in which we perform the testing.

I propose we then add a `tested` attribute to Python packages that corresponds to the second derivation. This is typically the attribute to use for CI as well.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26400
