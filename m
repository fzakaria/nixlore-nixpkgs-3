From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pythonPackages.bitbucket_api: fixes #19988
Date: Fri, 04 Nov 2016 08:04:31 +0000
Message-ID: <20148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20148
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`bitbucket_api` and `requests_oauth2` do not support `python3`. Also, `bitbucket_api` uses `requests_oauthlib` not `requests_oauth2`, and `requests_oauth2` does not depend on `requests_oauthlib`. Discovered this from `requirements.txt` of the packages.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] OS X
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
Testing `bitbucket_api`:
```sh
[10:49] igor@nixos-pc nixpkgs (bitbucket_api) $ nix-shell -I nixpkgs=~/nixpkgs -p pythonPackages.bitbucket_api
[10:52] igor@nixos-pc nixpkgs (bitbucket_api) [nix-shell] % python -m bitbucket.tests.public
.................
----------------------------------------------------------------------
Ran 17 tests in 5.614s

OK
```
And `requests_oauth2`:
```sh
[11:01] igor@nixos-pc nixpkgs (bitbucket_api) $ nix-shell -I nixpkgs=~/nixpkgs -p pythonPackages.requests_oauth2
[11:01] igor@nixos-pc nixpkgs (bitbucket_api) [nix-shell] % python
Python 2.7.12 (default, Jun 25 2016, 21:49:32) 
[GCC 5.4.0] on linux2
Type "help", "copyright", "credits" or "license" for more information.
>>> import oauth2
>>> from oauth2 import OAuth2
>>> OAuth2.token_url
'/oauth/token'
>>> 
```
After `nox-review`:
```sh
Result in /run/user/1000/nox-review-e094idbo
total 0
lrwxrwxrwx 1 igor users 75 Nov  4 10:46 result -> /nix/store/gkm6dvbdks87yzv99fkq0gbbwzlnzhr0-python2.7-requests-oauth2-0.1.1
lrwxrwxrwx 1 igor users 73 Nov  4 10:46 result-2 -> /nix/store/143byqpyknrhfaqfxvi0apz705w45iz2-python2.7-bitbucket-api-0.4.4
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20148
base-commit: c2cea84fac486a2b38545e7758a53a87d56eff26
