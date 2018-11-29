From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Trouble using nixos-containers programmatically as non-wheel user
Date: Thu, 29 Nov 2018 19:16:47 +0000
Message-ID: <51245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51245
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Maybe I'm looking at this wrong, but it seems like there are some security issues with certain use cases of containers. You've gotta be in a wheel group to use `nixos-container run`, for instance, and it would be quite ideal for our particular use case if non-admin users could make use of nixos-containers from a programmatic standpoint.

`nixos-container login` currently seems to be the only way to do this, which is fairly interactive in nature.

I might be able to work on a solution for this, but not sure it will be very simple. Best thing I can think of at the moment, which isn't perfect:

1. Install ssh in container.
2. Create wrapper/utility to inject ssh authorized keys into container user that host user has the private key for. 
3. Create a wrapper command to automatically call ssh as desired to get into the container user from the host.

From what I could tell (which could be wrong) systemd doesn't seem to provide a more direct way to achieve non-password based authentication.

##  tech  details:

  - system: `"x86_64-linux"`
 - host os: `Linux 4.14.83, NixOS, 18.03.133379.9c96d120aa7 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(nixos): `""`
 - channels(root): `"nixos-18.03.133379.9c96d120aa7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51245
