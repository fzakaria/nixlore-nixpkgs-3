From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.networkmanager_strongswan does not work with NetworkManager
Date: Wed, 27 Sep 2017 20:21:53 +0000
Message-ID: <29873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29873
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Connecting to a VPN via strongswan/NetworkManager does not work. `charon-nm` is missing. If I remember this right, there is a flag (`--enable-nm`) for the configure script of strongswan build, which causes strongswan to also build the `charon-nm`. If this flag is not set, `charon-nm` will not be built. Further information on the needed compile flags for NetworkManager support can be found [here](https://wiki.strongswan.org/projects/strongswan/wiki/NetworkManager#Installation). I think these should be added to the build of the `pkgs.networkmanager_strongswan`, as it only makes sense to have the special NetworkManager related build flags enabled for a dedicated networkmanager_strongswan package.

### Steps to reproduce
Install NetworkManager with networkmanager_strongswan package. Add a valid strongswan VPN connection. Try to connect.

## Technical details
**Relevant nix expression:**
```
 networking.networkmanager = {
                        enable = true;
                        packages = [ pkgs.networkmanager_strongswan ];
};
```
**Error:**
```
Sep 27 21:59:16 hostname NetworkManager[2445]: <warn>  [1506542356.1435] vpn-connection[0xabf120,4d128ccf-4a61-43b6-9b2b-a631d5ddd5fb,"My VPN",0]: Could not launch the VPN service. error: Failed to execute child process "/nix/store/p9jwifzhb9433nwfrq7jibkmsrsbwydp-NetworkManager-strongswan-1.4.1/libexec/ipsec/charon-nm" (No such file or directory).
```
* System: 17.03.1849.1e30a7c617 (Gorilla)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: "17.03.1849.1e30a7c617"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29873
