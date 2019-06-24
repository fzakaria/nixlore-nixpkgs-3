From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use -isystem for dependency headers
Date: Mon, 24 Jun 2019 02:05:11 +0000
Message-ID: <63712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63712
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Our usage of ```-I``` instead of ```-isystem``` can lead to weird errors like in https://github.com/NixOS/nixpkgs/issues/59929. Basically, we GCC emits warnings from headers included with ```-I```, but not with those included with ```-isystem```. We probably don't want to include warnings from headers included as dependencies. This should make logs a lot easier to read. Likewise, we should always use ```-iframework``` for framework directories.

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63712
