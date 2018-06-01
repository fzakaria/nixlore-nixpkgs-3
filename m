From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fixed-output derivation produced path XXX instead of the expected hash YYY for fetchFromGithub
Date: Fri, 01 Jun 2018 22:39:07 +0000
Message-ID: <41374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41374
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this:

```
    src = fetchFromGitHub {
      repo = "bup";
      owner = "nh2";
      rev = "5170c3fde72d45ddcf4e1d657e2788f7b4560831";
      sha256 = "0401067152dx9z878d4l6dryy7f611g2bm8rq4dyn366w6c9yrcb";
    };
```

building it after an upgrade to `nixpkgs-18.03`, I get

```
fixed-output derivation produced path '/nix/store/cn22m5wz95whqi4wgzfw5cfz9knslak4-source' with sha256 hash '1c0sv4rqixvinrc7vmdmgm6gf7f9dc7blscp9372v1hcfzg15r0z' instead of the expected hash '0401067152dx9z878d4l6dryy7f611g2bm8rq4dyn366w6c9yrcb'
cannot build derivation '/nix/store/8savxwnx8yw7r1ccrc00l680lmq5c15f-bup-0.29.1-network-fs-improvements.drv': 1 dependencies couldn't be built
```

What's going on? How can the hash change given that my `rev` is fixed to a commit SHA?

I've #39308 but that's because of file upper/lower case normalisation on Darwin, and I'm on Linux.

Maybe `fetchFromGithub` changed?

## Technical details

* `nix` on Ubuntu 16.04
* `nix (Nix) 2.0.2`; the earlier fixed-output derivation was obtained with the last `1.11` point release

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41374
