From: "rsoeldner" <rsoeldner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No route to hast, texlive.combined.scheme-full
Date: Fri, 02 Mar 2018 07:25:29 +0000
Message-ID: <36202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36202
X-GitHub-Login: rsoeldner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Installing `texlive.combined.scheme-full` returns the the following snipp:

```
....
trying http://146.185.144.154/texlive-2016/cool.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0building path(s) ‘/nix/store/151zzr2scww5ycgbczd2b0hlsf50593m-coolstr-2.2’
100 10204  100 10204    0     0   148k      0 --:--:-- --:--:-- --:--:--  150k
building path(s) ‘/nix/store/xs38m6k1fg71i8k01903g8bpgwznr70h-coolthms-1.2’
100 2914k  100 2914k    0     0   233k      0  0:00:12  0:00:12 --:--:-- 77570

trying http://146.185.144.154/texlive-2016/coollist.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (7) Failed to connect to 146.185.144.154 port 80: No route to host
error: cannot download coollist-1.4 from any mirror
builder for ‘/nix/store/08bydap0mbpwyxcvwjjrh4zfnn4dbjv5-coollist-1.4.drv’ failed with exit code 1
killing process 13561
killing process 13501
killing process 13525
killing process 12660
killing process 9840
cannot build derivation ‘/nix/store/iq6rllrl315zza08zbjhw464q8b8qk6z-texlive-combined-full-2016.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/asj9c7g7fjn8ikhija1r27jkfklr6qdz-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/hm8f99gdrpvn4i43jprzix8kqnzf15r9-nixos-system-rsoeldner-nixos-17.09.3076.38d7371dddd.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/hm8f99gdrpvn4i43jprzix8kqnzf15r9-nixos-system-rsoeldner-nixos-17.09.3076.38d7371dddd.drv’ failed
```


### Steps to reproduce
```
 environment.systemPackages = with pkgs; [
   texlive.combined.scheme-full
  ];
```
## Technical details

```
nix-shell -p nix-info --run "nix-info -m"                                                                                          ~/work/generalStuff/test-task-master-serokell/doc
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.84, NixOS, 17.09.3076.38d7371dddd (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36202
