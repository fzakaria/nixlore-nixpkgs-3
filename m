From: "jethrokuan" <jethrokuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python36Packages.thinc fails to build
Date: Sun, 02 Sep 2018 09:25:17 +0000
Message-ID: <45940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45940
X-GitHub-Login: jethrokuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Installation of thinc fails on the dependency of hypothesis.
```
Processing ./thinc-6.11.2-cp36-cp36m-linux_x86_64.whl
Requirement already satisfied: murmurhash<0.29,>=0.28 in /nix/store/aix3k95szhwrrc6n8zjap18q52sf1rn6-python3.6-murmurhash-0.28.0/lib/python3.6/site-packages (from thinc==6.11.2) (0.28.0)
Requirement already satisfied: termcolor<1.2.0,>=1.1.0 in /nix/store/5jqky19hsbzimzankkk3ch5a9zb0lx5d-python3.6-termcolor-1.1.0/lib/python3.6/site-packages (from thinc==6.11.2) (1.1.0)
Requirement already satisfied: preshed<2.0.0,>=1.0.0 in /nix/store/9w88s0fdp1ymnmpmmgi7nfkc45cmzww3-python3.6-preshed-1.0.1/lib/python3.6/site-packages (from thinc==6.11.2) (1.0.1)
Requirement already satisfied: plac<1.0,>=0.9 in /nix/store/2s50s9c1j0imd82nwwa2amdywjkb3hw0-python3.6-plac-0.9.6/lib/python3.6/site-packages (from thinc==6.11.2) (0.9.6)
Requirement already satisfied: cymem<1.32.0,>=1.30 in /nix/store/53vv4rssfzyafmbzrfn8g8xmc9pjsy42-python3.6-cymem-1.31.2/lib/python3.6/site-packages (from thinc==6.11.2) (1.31.2)
Requirement already satisfied: six in /nix/store/3p1n3i15xya9lq0bs1xsi71p66idsbpf-python3.6-six-1.11.0/lib/python3.6/site-packages (from thinc==6.11.2) (1.11.0)
Requirement already satisfied: numpy>=1.7 in /nix/store/d03g3fr5qsg3v97rjvflm98bgyk4s5kf-python3.6-numpy-1.14.5/lib/python3.6/site-packages (from thinc==6.11.2) (1.14.5)
Requirement already satisfied: tqdm<5.0.0,>=4.10.0 in /nix/store/i7gl0kva2bac9m6vmwvbkl3xsfij1kss-python3.6-tqdm-4.23.4/lib/python3.6/site-packages (from thinc==6.11.2) (4.23.4)
Requirement already satisfied: wrapt<1.11.0,>=1.10.0 in /nix/store/kiqcijkdxxqnxcy2n3zb4871921c3n09-python3.6-wrapt-1.10.11/lib/python3.6/site-packages (from thinc==6.11.2) (1.10.11)
Requirement already satisfied: cytoolz in /nix/store/c2hwpd1w4rv2d65vwjszdsk8h07asg81-python3.6-cytoolz-0.9.0.1/lib/python3.6/site-packages (from thinc==6.11.2) (0.9.0.1)
Requirement already satisfied: msgpack-numpy>=0.4.1 in /nix/store/2m001mb8cqm8bdq89wf6f30n9y3i3v65-python3.6-msgpack-numpy-0.4.3.1/lib/python3.6/site-packages (from thinc==6.11.2) (0.4.3.1)
Collecting hypothesis<3,>=2 (from thinc==6.11.2)
  Could not find a version that satisfies the requirement hypothesis<3,>=2 (from thinc==6.11.2) (from versions: )
No matching distribution found for hypothesis<3,>=2 (from thinc==6.11.2)
builder for '/nix/store/4imcg31ycabw18vjzp6vwhl7bbs54l7s-python3.6-thinc-6.11.2.drv' failed with exit code 1
error: build of '/nix/store/4imcg31ycabw18vjzp6vwhl7bbs54l7s-python3.6-thinc-6.11.2.drv' failed
```
I can't seem to locate the enforcement of the hypothesis dependency in their `setup.py` anywhere.

### Steps to reproduce
Run `nix-env -iA nixos.python36Packages.thinc`

## Technical details
- system: `"x86_64-linux"`
 - host os: `Linux 4.18.5, NixOS, 18.09pre150708.083220867c7 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(jethro): `""`
 - channels(root): `"nixos-18.09pre150708.083220867c7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45940
