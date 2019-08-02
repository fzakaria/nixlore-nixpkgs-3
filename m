From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Love 0.7 broken on master and 19.03
Date: Fri, 02 Aug 2019 11:56:56 +0000
Message-ID: <65786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65786
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Love 0.7 doesn't build at the moment.

```
nix build -f channel:nixos-19.03 love_0_7
builder for '/nix/store/givchn1sx30qh0swhga4rsprqnzg6w6v-love-0.7.2.drv' failed with exit code 1; last 10 log lines:
  checking dynamic linker characteristics... GNU/Linux ld.so
  checking how to hardcode library paths into programs... immediate
  checking for library containing sqrt... -lm
  checking for library containing SDL_Init... -lSDL
  checking for library containing glLoadIdentity... -lGL
  checking for library containing alSourcePlay... -lopenal
  checking for library containing lua_pcall... -llua
  checking for library containing ilInit... -lIL
  checking for library containing mng_initialize... no
  configure: error: DevIL needs MNG
[0 built (1 failed)]
error: build of '/nix/store/givchn1sx30qh0swhga4rsprqnzg6w6v-love-0.7.2.drv' failed
````

After adding libmng it fails during compiling.

**To Reproduce**

`nix build -f channel:nixos-19.03 love_0_7`

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.0, NixOS, 19.03.173214.4cc5592fe2d (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"home-manager-19.03, nixos-19.03.173202.31d476b8797, nixos-unstable-19.09pre186857.239fffc90d7, nixpkgs-19.03"`
 - channels(addy): `"nixos-19.03.173214.4cc5592fe2d, nixos-unstable-19.09pre186857.239fffc90d7, nixpkgs-19.03.173214.4cc5592fe2d"`
 - nixpkgs: `/home/addy/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: love_0_7 rimshot
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65786
