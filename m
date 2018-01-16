From: "criena" <criena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ClamAV cannot access exim mail queue for scanning
Date: Tue, 16 Jan 2018 15:11:05 +0000
Message-ID: <33938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33938
X-GitHub-Login: criena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

ClamAV is running as a daemon. Exim stores a received email and tells clamd via its socket where to find the file. ClamAV then tries to access the path, but fails with "permission denied".

First issue I found and fixed was to add clamav to the exim group, since exim saves the file with exim:exim and 640 access rights. Unfortunately this didn't do the trick.

Could this be some kind of sandboxing issue?

### Steps to reproduce

I enabled ClamAV:

> services.clamav = {
>   daemon.enable = true;
>   updater.enable = true;
> };

And configured exim to find the socket:

>av_scanner = clamd:/run/clamav/clamd.ctl

So far everything works, exim can communicate with clamd and also reports the error back that clamd wasn't able to access the file due to permission issues.

## Technical details

> Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.76, NixOS, 17.09.2752.fea24301317 (Hummingbird)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2752.fea24301317"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33938
