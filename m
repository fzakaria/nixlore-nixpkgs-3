From: "xurei" <xurei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot download google-chrome 65 from servers
Date: Thu, 03 May 2018 10:31:12 +0000
Message-ID: <39916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39916
X-GitHub-Login: xurei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
On 17.09, after a `sudo nix-channel --update`, Google Chrome is not found on the servers.


### Steps to reproduce
`nixos-rebuild switch`


## Technical details

Trace :
```
trying http://repo.fdzh.org/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_65.0.3325.162-1_amd64.deb
curl: (22) The requested URL returned error: 404 
error: cannot download google-chrome-stable_65.0.3325.162-1_amd64.deb from any mirror
```

nix-shell -p nix-info --run "nix-info -m" : 
```
- system: `"x86_64-linux"`
 - host os: `Linux 4.9.86, NixOS, 17.09.3204.d16ffa15090 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.3243.bca2ee28db4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39916
