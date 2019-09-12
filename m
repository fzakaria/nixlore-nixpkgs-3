From: "hkjn" <hkjn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tor-browser-bundle-bin 8.5.4 no longer available from mirrors
Date: Thu, 12 Sep 2019 11:15:49 +0000
Message-ID: <68546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68546
X-GitHub-Login: hkjn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Description**

(Similar to #64361, which seems outdated?)

The 8.5.4 version of tor-browser-bundle-bin package does not build at current `master` (https://github.com/NixOS/nixpkgs/commit/2e47cb88ea081af47df986f17df341ac0265a8a4).

**To Reproduce**
Steps to reproduce the behavior:
1. `git clone https://github.com/NixOS/nixpkgs .`
2. `nix-rebuild switch -I $(pwd) --upgrade`
3. `nix-env -iA nixpkgs.tor-browser-bundle-bin`

Attempting to install the package fails:
```
$ nix-env -iA nixpkgs.tor-browser-bundle-bin

replacing old 'tor-browser-bundle-bin-9.0a6'
installing 'tor-browser-bundle-bin-8.5.4'
these derivations will be built:
  
/nix/store/bs1v8mzd0hkix495ph0lgxslpyjhpgz6-tor-browser-linux64-8.5.4_en-US.tar.xz.drv
[...]
building '/nix/store/bs1v8mzd0hkix495ph0lgxslpyjhpgz6-tor-browser-linux64-8.5.4_en-US.tar.xz.drv'...

trying https://github.com/TheTorProject/gettorbrowser/releases/download/v8.5.4/tor-browser-linux64-8.5.4_en-US.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found

trying https://dist.torproject.org/torbrowser/8.5.4/tor-browser-linux64-8.5.4_en-US.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download tor-browser-linux64-8.5.4_en-US.tar.xz from any mirror
builder for 
'/nix/store/bs1v8mzd0hkix495ph0lgxslpyjhpgz6-tor-browser-linux64-8.5.4_en-US.tar.xz.drv' 
failed with exit code 1
cannot build derivation '/nix/store/xwga10zf487k81qws69ry2vj0ksgp42v-tor-browser-bundle-bin-8.5.4.drv': 1 
dependencies couldn't be built
error: build of '/nix/store/xwga10zf487k81qws69ry2vj0ksgp42v-tor-browser-bundle-bin-8.5.4.drv' failed
```

**Expected behavior**

Package installs successfully.

**Additional context**

Viewing https://dist.torproject.org/torbrowser/, versions 8.5.5, 8.5.6 and 9.0a6 are the only one accessible from that mirror. I'm not sure why the earlier released versions no longer are published.

**Metadata**

```
$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.67, NixOS, 19.03.git.0c60407 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173486.cf018a7c558"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: tor-browser-bundle-bin
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68546
