From: "danieroux" <danieroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libffi: Does not build on OSX 10.7.5
Date: Tue, 03 Sep 2013 15:34:18 +0000
Message-ID: <907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/907
X-GitHub-Login: danieroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Started completely clean

```
sudo rm -rf /nix
rm ~/.nix-channels ~/.nix-profile
rm -rf ~/.nix-defexpr ~/.nixpkgs/
cd / && \
sudo tar xfj ~/Downloads/nix-1.5.3-x86_64-darwin.tar.bz2 && \
sudo chown -R danie /nix && \
nix-finish-install
```
# Then build from https://github.com/NixOS/nixpkgs/pull/902

```
$ cd ~/source/nixpkgs && git rev-parse --verify HEAD
f6114a880eb859c8e034e461bfd6b63134dc1e0f
$ nix-env -Ki libffi -f ~/source/nixpkgs 2>&1 | tee /tmp/libffi.log
```
# Fails to build

```
no such instruction: `vmovdqa %xmm0, (%rsi)'
```
# Log files
- https://gist.github.com/danieroux/6425492
- libffi.log: The tee'd result of nix-env -Ki
- config.log: nix-build-libffi-3.0.13.drv-3/libffi-3.0.13/x86_64-apple-darwin11.4.2/config.log

---
GitHub: https://github.com/NixOS/nixpkgs/issues/907
