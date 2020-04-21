From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hakyll package on 20.03 has preview server disabled
Date: Tue, 21 Apr 2020 11:27:03 +0000
Message-ID: <85670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85670
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The `hakyll` package on NixOS 20.03 has the preview server disabled, but this does not seem to be explicitly configured anywhere, and the dependencies are still pulled in which suggests that this isn't intentional. Previously the preview server has always been available, so I was hoping this could be reinstated.

**To Reproduce**
1. `git clone https://github.com/vaibhavsagar/website`
2. `cd website`
3. `git checkout b07fce730ed566300e0a6304e875965b5bb1a7ff`
4. `nix-shell --run 'runhaskell site.hs server'`

**Expected behavior**
A web server is launched.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
I looked at the source and couldn't find any mentions of `previewServer`, which is the flag that disables the preview server for Hakyll.

**Notify maintainers**
@cdepillabout(?)

**Metadata**
This is my system info, although the problem is with commit `5272327b81ed355bbed5659b8d303cf2979b6953` of `nixpkgs` (see `versions.json` in my repository)

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.113, NixOS, 19.09.2345.6d445f8398d (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(vaibhavsagar): `""`
 - channels(root): `"nixos-19.09.2345.6d445f8398d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85670
