From: "candeira" <candeira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Binary cache failover stalls when DNS lookup fails (while using 'nix-env -i' to install software)
Date: Fri, 02 Aug 2019 06:24:19 +0000
Message-ID: <65768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65768
X-GitHub-Login: candeira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I've set up my laptop's binary caches on /nixos/configuration.nix like so:

binaryCaches = [ "http://dymaxion.local" "https://cache.nixos.org" ];

When the laptop is not not on the same network as the dymaxion.local host, mdns lookup fails, goes into exponential backoff, and stalls a user-run nix-env install:

```
$ nix-env -iA nixpkgs.fzf
installing 'fzf-0.18.0'
warning: unable to download 'http://dymaxion.local/0d4dk7i4c1dsrkbkprj7a79p22hf143f.narinfo': Couldn't resolve host name (6); retrying in 285 ms
warning: unable to download 'http://dymaxion.local/n9gp6v586g8y53wwhnqvlna7mwq7jnmh.narinfo': Couldn't resolve host name (6); retrying in 299 ms
warning: unable to download 'http://dymaxion.local/0d4dk7i4c1dsrkbkprj7a79p22hf143f.narinfo': Couldn't resolve host name (6); retrying in 606 ms
warning: unable to download 'http://dymaxion.local/n9gp6v586g8y53wwhnqvlna7mwq7jnmh.narinfo': Couldn't resolve host name (6); retrying in 537 ms
warning: unable to download 'http://dymaxion.local/n9gp6v586g8y53wwhnqvlna7mwq7jnmh.narinfo': Couldn't resolve host name (6); retrying in 1252 ms
warning: unable to download 'http://dymaxion.local/0d4dk7i4c1dsrkbkprj7a79p22hf143f.narinfo': Couldn't resolve host name (6); retrying in 1116 ms
warning: unable to download 'http://dymaxion.local/0d4dk7i4c1dsrkbkprj7a79p22hf143f.narinfo': Couldn't resolve host name (6); retrying in 2553 ms
```

I've retested this with a made-up domain ("http://dirilimaxionista.com") and an existing, but not-a-nixos-cache domain ("http://dymaxion.com"). 

- dirilimaxionista.com: The behaviour in the case of DNS lookup failure is the same as the case of mdns failure: nix-env -i fails or takes forever. 
- The behaviour in the case of an existing, not-nixos-cache domain is the expected: nix fails over to the next cache listed, and install succeds.

**To Reproduce**
Steps to reproduce the behavior:
1. Set binaryCaches = [ "http://examplethatdoesnotexist.com" "https://cache.nixos.org" ]
1.5 Test that it doesn't exist: 
```
$ host examplethatdoesnotexist.com
Host examplethatdoesnotexist.com not found: 3(NXDOMAIN)
```
2. As root, run `nixos-rebuild test`
3. As a regular user, attempt an install with `nix-env -i`.

**Expected behavior**

nix-env would install successfully, failing through the first binary cache set in the configuration, and using the second.
**Screenshots**

![image](https://user-images.githubusercontent.com/91694/62348900-84fa2b00-b541-11e9-81c6-148d7308e7d4.png)


**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
$ nix run nixpkgs.nix-info -c nix-info -m
[2 copied (1.7 MiB), 0.3 MiB DL]
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.62, NixOS, 19.03.173201.defa89ffaef (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(kandinski): `"nixpkgs-19.09pre186574.88d9f776091, nixos-18.09-18.09beta230.32c008a946c"`
 - channels(root): `"nixos-19.03.173201.defa89ffaef"`
 - nixpkgs: `/home/kandinski/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65768
