From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: toggldesktop: fails to build
Date: Tue, 08 Jan 2019 22:15:50 +0000
Message-ID: <53676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53676
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`toggldesktop` fails to build.

### Steps to reproduce

https://hydra.nixos.org/job/nixpkgs/trunk/toggldesktop.x86_64-linux

## Technical details

The build error is in an internal dependency, `qt-oauth-lib`. The nix derivation uses the upstream version from Github but Toggl is actually using a vendored internal version that has a number of fixes in it. The build error is due to using the discontinued `QtWebKit` library. Toggl's internal version uses `QtWebEngine`. This problem has been noted in #53079.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53676
