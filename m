From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spotify crashes: libGL.so.1 missing symbol drmGetDevices2
Date: Fri, 16 Jun 2017 08:15:26 +0000
Message-ID: <26617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26617
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Spotify crashes on start because libGL is missing a symbol


### Steps to reproduce
```
$ spotify
/home/gilligan/.nix-profile/bin/spotify: /nix/store/pklsbgqx7h471k4qf1asq353iqsqmbi2-spotify-1.0.48.103.g15edf1ec-94/lib/spotify/libssl.so.1.0.0: no version information available (required by /home/gilligan/.nix-profile/bin/spotify)
/home/gilligan/.nix-profile/bin/spotify: /nix/store/pklsbgqx7h471k4qf1asq353iqsqmbi2-spotify-1.0.48.103.g15edf1ec-94/lib/spotify/libcrypto.so.1.0.0: no version information available (required by /home/gilligan/.nix-profile/bin/spotify)
/home/gilligan/.nix-profile/bin/spotify: /nix/store/f5vcin9z7gi1q5y3i7r6c4gipiypsssl-curl-7.52.1/lib/libcurl.so.4: no version information available (required by /home/gilligan/.nix-profile/bin/spotify)
/home/gilligan/.nix-profile/bin/spotify: symbol lookup error: /run/opengl-driver/lib/libGL.so.1: undefined symbol: drmGetDevices2

```


## Technical details

* System: 17.09pre108553.0011f9065a (Hummingbird)
* Nix version: 1.11.9
* Nixpkgs version: 17.09pre108553.0011f9065a
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26617
