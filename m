From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome doesn't to build (curls fail)
Date: Wed, 02 Aug 2017 15:27:07 +0000
Message-ID: <27811.c319707346@nixpkgs.nixlore.dev>
In-Reply-To: <27811@nixpkgs.nixlore.dev>
References: <27811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27811#issuecomment-319707346
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
→ nix-env -iA nixos.google-chrome                                                                                                                          ~
installing ‘google-chrome-58.0.3029.110’
these derivations will be built:
  /nix/store/nwqamzdi5skjpp8l58vrzhakyrdw70nb-google-chrome-stable_58.0.3029.110-1_amd64.deb.drv
  /nix/store/y9vv9y8zifin17yz8g3rz21pkhydv5qi-google-chrome-58.0.3029.110.drv
building path(s) ‘/nix/store/sjkrivkdyfxh8l8vr8vqij39sc93kwzz-google-chrome-stable_58.0.3029.110-1_amd64.deb’

trying https://dl.google.com/linux/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_58.0.3029.110-1_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 

trying http://95.31.35.30/chrome/pool/main/g/google-chrome-stable/google-chrome-stable_58.0.3029.110-1_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (7) Failed to connect to 95.31.35.30 port 80: Connection refused

trying http://mirror.pcbeta.com/google/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_58.0.3029.110-1_amd64.deb
Warning: Transient problem: timeout Will retry in 1 seconds. 3 retries left.
Warning: Transient problem: timeout Will retry in 2 seconds. 2 retries left.
Warning: Transient problem: timeout Will retry in 4 seconds. 1 retries left.
curl: (6) Couldn't resolve host 'mirror.pcbeta.com'

trying http://repo.fdzh.org/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_58.0.3029.110-1_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   185  100   185    0     0    305      0 --:--:-- --:--:-- --:--:--   352
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
curl: (22) The requested URL returned error: 404 
error: cannot download google-chrome-stable_58.0.3029.110-1_amd64.deb from any mirror
builder for ‘/nix/store/nwqamzdi5skjpp8l58vrzhakyrdw70nb-google-chrome-stable_58.0.3029.110-1_amd64.deb.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/y9vv9y8zifin17yz8g3rz21pkhydv5qi-google-chrome-58.0.3029.110.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/y9vv9y8zifin17yz8g3rz21pkhydv5qi-google-chrome-58.0.3029.110.drv’ failed
```

is the log against https://d3g5gsiof5omrk.cloudfront.net/nixos/17.03/nixos-17.03.1640.5eb78b6997/nixexprs.tar.xz’
