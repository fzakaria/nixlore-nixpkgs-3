From: "moaxcp" <moaxcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dropbox will not install when run
Date: Mon, 29 Jan 2018 03:47:15 +0000
Message-ID: <34370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34370
X-GitHub-Login: moaxcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Dropbox is added to my nixos configuration. When I run dropbox this is the output:

```
john@n1 ~> dropbox
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 70.5M  100 70.5M    0     0   161k      0  0:07:27  0:07:27 --:--:--  270k
tar: /etc/user/john: Cannot open: No such file or directory
tar: Error is not recoverable: exiting now
```

My home is in /etc/user/john. I'm wondering if this has anything to do with the error.

I sort of think it is failing somewhere on this line. https://github.com/NixOS/nixpkgs/blob/dbb774c5e1a9fde65aa6f1010e0e8a8df2b786c9/pkgs/applications/networking/dropbox/default.nix#L71

Update: Downloaded the file and ran the tar command. Even with ~/.dropbox-dist do_install still runs from the dropbox script.

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.15, NixOS, 17.09.2873.4c3c0e824aa (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2873.4c3c0e824aa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34370
