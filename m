From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchcargo is non-deterministic
Date: Tue, 22 Mar 2016 20:13:40 +0000
Message-ID: <14125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14125
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: (run `uname -a`) 4.5.0
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...) 16.09.git.cd86f80 (Flounder)
- Nix version: (run `nix-env --version`) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) 16.09.git.cd86f80
## Describe your issue here

During testing of https://github.com/NixOS/nixpkgs/pull/14088 I managed to get at least two different hashes for `exa`. After some discussion with @jgillich it seems that this derivation can produce non-deterministic output.
### Expected result

Hashes of `fetchcargo` outputs are always the same.
### Actual result

They are not.
### Steps to reproduce

Build `exa` several times.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14125
