From: "jarry9" <jarry9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: http 500 when downloading libSM from binary cache
Date: Thu, 01 Jun 2017 19:37:09 +0000
Message-ID: <26307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26307
X-GitHub-Login: jarry9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I installed many packages from store. But only skype gives error when installing.
```
nix-env -i skype --arg config '{ allowUnfree = true; }'

--------------------------output last lines-----------------

100  6896  100  6896    0     0  10510      0 --:--:-- --:--:-- --:--:-- 10758

fetching path ‘/nix/store/45cmlda0pk4d17zy4afnn1hk47dxhz1f-libX11-1.6.5-dev’...

*** Downloading ‘https://cache.nixos.org/nar/1ryc5rh496brlmcq2p10kgvl988z3i8ywaa5niffrhsbhh0pz734.nar.xz’ to ‘/nix/store/45cmlda0pk4d17zy4afnn1hk47dxhz1f-libX11-1.6.5-dev’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 40088  100 40088    0     0   135k      0 --:--:-- --:--:-- --:--:--  142k

fetching path ‘/nix/store/mh3gpwf16aj9crl61d5qnsn7mpx638hm-libSM-1.2.2-dev’...

*** Downloading ‘https://cache.nixos.org/nar/1r69jsd3k9fjh9cjsx60lv9qvf8qcff3g4ng0pams20wafyn85h9.nar.xz’ to ‘/nix/store/mh3gpwf16aj9crl61d5qnsn7mpx638hm-libSM-1.2.2-dev’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
curl: (22) The requested URL returned error: 500 
/nix/store/5cpnwwnasypdi7p0av6qbaf52y99gmdz-xz-5.2.2-bin/bin/xz: (stdin): File format not recognized
error: unexpected end-of-file
download of ‘https://cache.nixos.org/nar/1r69jsd3k9fjh9cjsx60lv9qvf8qcff3g4ng0pams20wafyn85h9.nar.xz’ failed: No such file or directory
could not download ‘/nix/store/mh3gpwf16aj9crl61d5qnsn7mpx638hm-libSM-1.2.2-dev’ from any binary cache
fetching path ‘/nix/store/mh3gpwf16aj9crl61d5qnsn7mpx638hm-libSM-1.2.2-dev’ failed with exit code 1
fetching path ‘/nix/store/91b2lpm9kwngsj5si5djgijwfg91ynpv-libXau-1.0.8-dev’...
killing process 15493
cannot build derivation ‘/nix/store/z7w5gnagqapvkhgdxg4815ai0xy4hrb9-skype-4.3.0.37.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/z7w5gnagqapvkhgdxg4815ai0xy4hrb9-skype-4.3.0.37.drv’ failed
```
---------------------------------------------------------------

## Technical details
* System: Ubuntu 16.04 LTS Eng 64 bit
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: 17.09pre108299.ec9a23332f

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26307
