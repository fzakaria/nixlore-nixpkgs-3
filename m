From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bash patch 42 sha checksum is wrong
Date: Thu, 17 Dec 2015 18:51:34 +0000
Message-ID: <11793.c165546310@nixpkgs.nixlore.dev>
In-Reply-To: <11793@nixpkgs.nixlore.dev>
References: <11793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11793#issuecomment-165546310
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On what Nixpkgs version? On the current master and release-15.09, this should not happen, because the patch will be fetched from tarballs.nixos.org:

```
$ nix-build -A bash.patches.41 --check
checking path(s) ‘/nix/store/pdwz581jbf27cm2lvmngrhnrbyd5bv7a-bash43-042’

trying http://tarballs.nixos.org/sha256/1bwhssay66n75fy0pxcrwbm032s6fvfg7dblzbrzzn5k38a56nmp
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed                                                                                                                 
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0                                                                                                                
100  1535  100  1535    0     0   7344      0 --:--:-- --:--:-- --:--:--  562k                                                                                                                
/nix/store/pdwz581jbf27cm2lvmngrhnrbyd5bv7a-bash43-042                                                                                                                                        
```
