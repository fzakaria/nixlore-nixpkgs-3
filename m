From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can not build stack projects that depend on hpack projects
Date: Thu, 09 Apr 2020 14:34:29 +0000
Message-ID: <84820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84820
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
We do not ship the same version of `hpack` as is vendored with `stack` upstream. This causes `stack.yaml.lock` files to be invalid as our `stack` generates different `cabal` ifles than the `stack`

**To Reproduce**
Steps to reproduce the behavior:
1.  have a stack file that has an extra-dep on a project that doesn't have cabal file .e.g https://github.com/wireapp/wire-server/blob/develop/stack.yaml#L93

2.  Have lockfile mismatch because the `hpack` versions generate slightly different cabal files
```
[arian@t490s:~/Projects/wire/wire-server]$ stack build
Cloning c6233c493b1a7c3df8099872bbc1f66c5f25d95f from https://github.com/bitemyapp/bloodhound
Mismatched package metadata for Repo from https://github.com/bitemyapp/bloodhound, commit c6233c493b1a7c3df8099872bbc1f66c5f25d95f
Found: bloodhound-0.17.0.0 with cabal file 853812a7ea6fde6a0d88ea4e7585f606eeb7f6c696ff2dcab138d26b276a47a7,3259 and tree 75111095142cc0f7bce196bc89c7494ba0576d0f63039a4953de6cda73ac38ba,4116
Expected: name == bloodhound, version == 0.17.0.0, tree == 75111095142cc0f7bce196bc89c7494ba0576d0f63039a4953de6cda73ac38ba,4116, cabal file == ab576560da2c4a87de631543f22e00cfec4ce545554220e4cf1033816b7695cd,3259
```

**Expected behavior**
Our stack should vendor the same version of hpack as upstream stack


**Other solutions**
Stack authors seem to agree that relying on `hpack` is bad for reproducibility precisely becuase it's unstable across releases https://tech.fpcomplete.com/blog/storing-generated-cabal-files


**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84820
