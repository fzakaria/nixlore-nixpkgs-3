From: "miguel-negrao" <miguel-negrao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: installing haskellPlatform doesn't seem to install any of the actual packages or ghc
Date: Mon, 16 Jun 2014 18:17:01 +0000
Message-ID: <2968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2968
X-GitHub-Login: miguel-negrao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
miguel@miguel-MacBookPro:~$ nix-env -iA nixpkgs.haskellPlatform
installing `haskell-platform-2013.2.0.0'
miguel@miguel-MacBookPro:~$ ls .nix-profile/lib/ghc-7.6.3/package.conf.d/
haskell-platform-2013.2.0.0.conf  haskell-platform-2013.2.0.0.installedconf
miguel@miguel-MacBookPro:~$ ls .nix-profile/lib/ghc-7.6.3/
package.conf.d
miguel@miguel-MacBookPro:~$ which ghc
/usr/bin/ghc
```

I only get ghc If I do 

```
miguel@miguel-MacBookPro:~$ nix-env -iA nixpkgs.haskellPackages.ghc
installing `ghc-7.6.3-wrapper'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2968
