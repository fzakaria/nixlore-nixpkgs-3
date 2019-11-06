From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nlohmann_json build timed out and blocking stable channel
Date: Wed, 06 Nov 2019 12:26:04 +0000
Message-ID: <72890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72890
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The stable channel was last updated 5 days before.
The blocking issue seems to be the build of nlohmann_json timing out.
https://hydra.nixos.org/build/105868032

**To Reproduce**
Steps to reproduce the behavior:
1. go to local nixpkgs repo: `cd code/nixpkgs/`
2. get latest changes: `git fetch upstream`
3. checkout stable channel: `git checkout release-19.09`
4. build: `nix-build . -A nlohmann_json`

That works, so there is no actual issue with the build.

The problem is that a test times out on the CI:
```
The following tests FAILED:
         80 - test-unicode_all (Timeout)
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72890
