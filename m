From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser doesn't work
Date: Sun, 30 Oct 2016 16:26:00 +0000
Message-ID: <20000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20000
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Can't start `qutebrowser`:

``` sh
[19:21] igor@nixos-pc ~ $ qutebrowser 
/nix/store/ladipyfpv57lhmvmsxbbwl6wbaghgc6m-qutebrowser-0.8.2/bin/..qutebrowser-wrapped-wrapped: line 3: /nix/store/ladipyfpv57lhmvmsxbbwl6wbaghgc6m-qutebrowser-0.8.2/bin/..qutebrowser-wrapped-wrapped: Argument list too long
```

I am able to start it using this way:

``` sh
[19:20] igor@nixos-pc ~ $ readlink -f `which qutebrowser `
/nix/store/ladipyfpv57lhmvmsxbbwl6wbaghgc6m-qutebrowser-0.8.2/bin/qutebrowser
[19:20] igor@nixos-pc ~ $ la /nix/store/ladipyfpv57lhmvmsxbbwl6wbaghgc6m-qutebrowser-0.8.2/bin/
total 28K
dr-xr-xr-x 2 root root 4.0K Jan  1  1970 .
dr-xr-xr-x 6 root root 4.0K Jan  1  1970 ..
-r-xr-xr-x 2 root root 1.8K Jan  1  1970 qutebrowser
-r-xr-xr-x 2 root root 1.4K Jan  1  1970 .qutebrowser-noqtpath
-r-xr-xr-x 3 root root  795 Jan  1  1970 .qutebrowser-wrapped
-r-xr-xr-x 3 root root  795 Jan  1  1970 ..qutebrowser-wrapped-wrapped
-r-xr-xr-x 2 root root 2.7K Jan  1  1970 ...qutebrowser-wrapped-wrapped-wrapped
[19:21] igor@nixos-pc ~ $ /nix/store/ladipyfpv57lhmvmsxbbwl6wbaghgc6m-qutebrowser-0.8.2/bin/...qutebrowser-wrapped-wrapped-wrapped 
19:21:14 INFO: Run :adblock-update to get adblock lists.
```
### Steps to reproduce

Just install `qutebrowser` and lauch it
## Technical details
- System: NixOS: 17.03pre94694.fa4167c (Gorilla)
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: 17.03pre94694.fa4167c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20000
