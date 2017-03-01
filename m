From: "res0nat0r" <res0nat0r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update from 16.03 to 16.09, problems with /var/setuid-wrappers
Date: Wed, 01 Mar 2017 19:22:26 +0000
Message-ID: <19862.c283441621@nixpkgs.nixlore.dev>
In-Reply-To: <19862@nixpkgs.nixlore.dev>
References: <19862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19862#issuecomment-283441621
X-GitHub-Login: res0nat0r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I appear to be getting hit by this.

```bash
$ sudo su -
sudo: /run/current-system/sw/bin/sudo must be owned by uid 0 and have the setuid bit set

$ ls -l /run/current-system/sw/bin/sudo
lrwxrwxrwx 1 root root 66 Jan  1  1970 /run/current-system/sw/bin/sudo -> /nix/store/sgw7jnji7fclpfw7kn049ilrnsrn06x5-sudo-1.8.19p2/bin/sudo

$ ls -l /run/current-system/sw/bin/sudo -L
-r-xr-xr-x 1 root root 149064 Jan  1  1970 /run/current-system/sw/bin/sudo
```
```bash
$  /run/booted-system/sw/bin/nixos-version
16.09.1512.6b28bd0 (Flounder)

$ /run/current-system/sw/bin/nixos-version
17.03pre101839.53a2baa (Gorilla)
```

I did run `nixos-rebuild switch` via `sudo`. I'm not sure how to salvage this now that I'm not able to get root access as I don't have a manual root passwd currently set.
