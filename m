From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build google-chrome-dev
Date: Fri, 02 Sep 2016 17:12:23 +0000
Message-ID: <18225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18225
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
### Steps to reproduce
1. Add `google-chrome-dev` to `environment.systemPackages` in `/etc/nixos/configuration.nix`
2. Run  `nixos-rebuild switch --upgrade` as root
3. See the following error message:
```
building path(s) ‘/nix/store/vcjj17n2nkf8bnf4hgkqhqbvcg2b3kr3-google-chrome-stable_52.0.2743.116-1_amd64.deb’

trying https://dl.google.com/linux/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_52.0.2743.116-1_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 46.9M  100 46.9M    0     0   306k      0  0:02:36  0:02:36 --:--:--  306k
building path(s) ‘/nix/store/vw41p1bnyl44sgrv0mbgamw10kcx9g9c-google-chrome-52.0.2743.116’
unpacking sources
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
substitute(): file '/nix/store/vw41p1bnyl44sgrv0mbgamw10kcx9g9c-google-chrome-52.0.2743.116/share/applications/google-chrome-unstable.desktop' does not exist
builder for ‘/nix/store/gs1zyy4xj1djbqwqpf3hzgvsp5mgqkv2-google-chrome-52.0.2743.116.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/1sh53bbxlhs266flz08agfhqadl2hl7l-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/4lj9l7bq4gqqva13mr2cswxfw7illsql-nixos-system-nix1-16.09pre90254.6b20d5b.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/4lj9l7bq4gqqva13mr2cswxfw7illsql-nixos-system-nix1-16.09pre90254.6b20d5b.drv’ failed
```
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
16.09pre90254.6b20d5b (Flounder)
```
- Nix version: (run `nix-env --version`)
```
nix-env (Nix) 1.11.3
```
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
"16.09pre90254.6b20d5b"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18225
