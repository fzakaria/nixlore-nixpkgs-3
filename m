From: "caugner" <caugner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud-client asks to connect accounts after each reboot
Date: Mon, 22 Apr 2019 09:02:58 +0000
Message-ID: <60012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60012
X-GitHub-Login: caugner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since the upgrade to NixOS 19.03 (and nextcloud-client 2.5.0), the `nextcloud-client` tells me `You have been logged out of ***@*** as user ***. Please login again` and asks me to `Connect to your account` after each reboot, even if I entered the login data during the last session.

### Steps to reproduce

1. Install `nextcloud-client` (in my case, globally).
2. Add one or more accounts (in my case, 4 accounts on 3 servers).
3. Reboot
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```terminal
$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/9z1b1ldrhxh7brsi6fxnyjm7gk8kiynv-bash-interactive-4.4-p23-dev
copying path '/nix/store/9z1b1ldrhxh7brsi6fxnyjm7gk8kiynv-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.35, NixOS, 19.03.172312.330b9fac600 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172312.330b9fac600"`
 - channels(hobby): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

--
Potential causes: #52355 #53881 #54484 #55673
Cc: @flokli @averelld @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60012
