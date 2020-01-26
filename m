From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bug in fetchFromGithub
Date: Sun, 26 Jan 2020 13:00:25 +0000
Message-ID: <78538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78538
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Apparantly `fetchSubmodules` argument is not considered while calculating output hash. Also `fetchSubmodules` is not mentioned in `nixpkgs` manual:

### Steps to reproduce

1. Run `nix-collect-garbage`

2. Try to build this derivation:
```
    rofi-latest = rofi.override {
      rofi-unwrapped = rofi-unwrapped.overrideAttrs (
        o: rec {
          src = fetchFromGitHub {
            owner = "davatorium";
            repo = "rofi";
            rev = "a35a898";
            sha256 = "0d79iarrrfqrqcq4j4frdnycnfsd5dnnz7q21q8y4bzlni2cq7r6";
            # fetchSubmodules = true;
          };
        }
      );
    };
```

It will fail since submodules are not fetched

3. Uncomment `fetchSubmodules` lines and try to build it again. It will fail since nix will try to build the source fetched in step 2 to build this new derivation as well.

4. Run `nix-collect-garbage` again, change the `sha256` to `0d79iarrrfqrqcq4j4frdnycnfsd5dnnz7q21q8y4bzlni2cq7r6`, and try to build it again. It should work.


## Technical details

```
 - system: `0`
 - host os: `Linux 4.19.80, NixOS, 19.09.976.c75de8bc12c (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(saga): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78538
