From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: propagatedNativeBuildInputs does not propagate
Date: Wed, 17 Jul 2019 17:26:21 +0000
Message-ID: <64992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64992
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If I add e.g. a hook in `propagatedNativeBuildInputs`, then I expect it to be executed by reverse dependencies. This is not the case. Putting it in `propagatedBuildInputs` solves the issue, but that should break cross-compilation.

Related issue https://github.com/NixOS/nixpkgs/issues/37991


### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

cc @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64992
