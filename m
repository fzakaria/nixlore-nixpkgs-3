From: "yawnt" <yawnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: oraclejdk is broken
Date: Mon, 16 May 2016 07:42:54 +0000
Message-ID: <15493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15493
X-GitHub-Login: yawnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm getting a No such file or directory when trying to build OracleJDK8
```
mv: cannot stat '/nix/store/9gawkw84h4j0jk0bp37l4fm13mnvnbn7-oraclejre-8u91/bin/jmc': No such file or directory
```
I checked in `$JDK_ARCHIVE/jre/bin` and jmc is not present, so I'm not sure why it should be trying to copy it
### Steps to reproduce

Add `oraclejdk8` to `environment.systemPackages` and build
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
- Nix version: (run `nix-env --version`)
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15493
