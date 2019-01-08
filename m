From: "kbayraktar" <kbayraktar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-chrome installation fails with return code 404
Date: Tue, 08 Jan 2019 12:28:02 +0000
Message-ID: <53649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53649
X-GitHub-Login: kbayraktar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When i want to install google-chrome from nix repository i get a return code of 404, because there is no stable release any more with this version number (google-chrome-69.0.3497.100'). -> this is what i did : 
```
╰─>$ NIXPKGS_ALLOW_UNFREE=1 nix-env -i google-chrome        
installing 'google-chrome-69.0.3497.100'
these derivations will be built:
  /nix/store/ddymwp4q5vwhy78ffyzaqf3vr976bbkm-google-chrome-stable_69.0.3497.100-1_amd64.deb.drv
  /nix/store/n0kmvanqwjljvqcfaksxpv3ggwlzfyv9-google-chrome-69.0.3497.100.drv
building '/nix/store/ddymwp4q5vwhy78ffyzaqf3vr976bbkm-google-chrome-stable_69.0.3497.100-1_amd64.deb.drv'...

trying https://dl.google.com/linux/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_69.0.3497.100-1_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 

trying http://95.31.35.30/chrome/pool/main/g/google-chrome-stable/google-chrome-stable_69.0.3497.100-1_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found

trying http://mirror.pcbeta.com/google/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_69.0.3497.100-1_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
Warning: Transient problem: HTTP error Will retry in 1 seconds. 3 retries 
Warning: left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
Warning: Transient problem: HTTP error Will retry in 2 seconds. 2 retries 
Warning: left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
Warning: Transient problem: HTTP error Will retry in 4 seconds. 1 retries 
Warning: left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 503 Service Unavailable

trying http://repo.fdzh.org/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_69.0.3497.100-1_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   185  100   185    0     0    353      0 --:--:-- --:--:-- --:--:--   353
  0     0    0     0    0     0      0      0 --:--:--  0:00:02 --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download google-chrome-stable_69.0.3497.100-1_amd64.deb from any mirror
builder for '/nix/store/ddymwp4q5vwhy78ffyzaqf3vr976bbkm-google-chrome-stable_69.0.3497.100-1_amd64.deb.drv' failed with exit code 1
cannot build derivation '/nix/store/n0kmvanqwjljvqcfaksxpv3ggwlzfyv9-google-chrome-69.0.3497.100.drv': 1 dependencies couldn't be built
error: build of '/nix/store/n0kmvanqwjljvqcfaksxpv3ggwlzfyv9-google-chrome-69.0.3497.100.drv' failed


``` 


### Steps to reproduce
i just executed : 
```
nix-env -i google-chrome
```
and got the result above.

Then i executed:
```
╰─>$ NIXPKGS_ALLOW_UNFREE=1 nix-env -i google-chrome    
```
and got the same result above.

I think that the version of google-chrome stable is not any longer available under the google URL and all mirrors which are used during installation process. The actual stable google-chrome version is 71.0.3578.98 since  Dec. 12. 2018 see (https://chromereleases.googleblog.com/search/label/Stable%20updates)

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the results.

╰─$ nix-shell -p nix-info --run "nix-info -m"                                                                      127 ↵
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.8-200.fc28.x86_64, Fedora, 28 (Cloud Edition)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(kayb): `"nixpkgs-19.03pre155674.81593e39bce"`
 - nixpkgs: `/home/kayb/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53649
