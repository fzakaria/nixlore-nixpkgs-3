From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ttyrec fails to start: Out of pty's
Date: Fri, 09 Sep 2016 09:13:32 +0000
Message-ID: <18460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18460
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

ttyrec fails with `Out of pty's` error message.

@zimbatm 
### Steps to reproduce

```
λ becky ~ → nox ttyrec                                                                                                                                                                      ~
Refreshing cache
1 ttyrec-1.0.8 (nixos.ttyrec)
    Terminal interaction recorder and player
2 ttyrec-1.0.8 (nixpkgs.ttyrec)
    Terminal interaction recorder and player
Packages to install: 2
installing ‘ttyrec-1.0.8’
these paths will be fetched (0.01 MiB download, 0.05 MiB unpacked):
  /nix/store/wfgccaa618p1bd1wygk78igllw92w6xf-ttyrec-1.0.8
fetching path ‘/nix/store/wfgccaa618p1bd1wygk78igllw92w6xf-ttyrec-1.0.8’...

*** Downloading ‘https://cache.nixos.org/nar/19ks5bbv3xf993ffrvja9nicl6p0i6mrxs4alc7fbzb8x80gg5xl.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/wfgccaa618p1bd1wygk78igllw92w6xf-ttyrec-1.0.8’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 11432  100 11432    0     0  19338      0 --:--:-- --:--:-- --:--:-- 19343

building path(s) ‘/nix/store/ai3gsip3ilypfjlpdg78xd68vfxi5isx-user-environment’
created 2325 symlinks in user environment
λ becky ~ → ttyrec                                                                                                                                                                          ~
Out of pty's
[1]    21627 terminated  ttyrec
λ becky ~ →                                                                                                                                                                                 ~
λ becky ~ → ttyrec test                                                                                                                                                                     ~
Out of pty's
[1]    21645 terminated  ttyrec test
λ becky ~ →                                                                                                                                                                                 ~

```
## Technical details
- System: 17.03.git.3263335 (Flounder)
- Nix version: nix-env (Nix) 1.11pre4273_71039be
- Nixpkgs version: 17.03.git.3263335M

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18460
