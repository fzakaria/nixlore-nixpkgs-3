From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hydron does not import correctly
Date: Sun, 12 Aug 2018 22:28:48 +0000
Message-ID: <44952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44952
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This issue follows upstream issue https://github.com/bakape/hydron/issues/33
The issue is that `hydron` must initialize first without `postgres`, and then after that, it can initialize and import with `postgres` just fine.

A temporary workaround until upstream is fixed is to:
- Stop the `hydron` service
- Remove the `hydron` folder (`dataDir`, default is `/var/lib/hydron`)
- Recreate it and set permissions as specified in the service file `systemd.services.hydron.preStart` (`nixos/modules/services/web-servers/hydron.nix`)
- Check the service for the path to the `hydron` executable
- Use `sudo -u hydron $HYDRONPATH serve`
- `Ctrl+C` after a few seconds
- Restart the `hydron` service and whenever `hydron-fetch` runs, it will import correctly.

Of course, ensure that `hydron` itself can access your files, either by adding your files to the `hydron` group, or by adding `hydron` to `users` or something else.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44952
