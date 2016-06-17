From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Syncthing fails to run (declarative users?)
Date: Fri, 17 Jun 2016 23:23:21 +0000
Message-ID: <16305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16305
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When configured with:
```
syncthing = {
    enable = true;
    user = "mrobbetts";
    dataDir = /home/mrobbetts;
};
```
the syncthing service fails to start.

I get this:
```
Jun 17 16:07:06 braid systemd[1]: Started Syncthing service.
Jun 17 16:07:06 braid syncthing[6676]: 16:07:06 WARNING: chmod /nix/store/nljn752dzyasy3b9pp9bzma98d0x5kxi-mrobbetts: read-only file system
Jun 17 16:07:06 braid systemd[1]: syncthing.service: Main process exited, code=exited, status=1/FAILURE
Jun 17 16:07:06 braid systemd[1]: syncthing.service: Unit entered failed state.
Jun 17 16:07:06 braid systemd[1]: syncthing.service: Failed with result 'exit-code'.
Jun 17 16:07:07 braid systemd[1]: syncthing.service: Service hold-off time over, scheduling restart.
Jun 17 16:07:07 braid systemd[1]: Stopped Syncthing service.
Jun 17 16:07:07 braid systemd[1]: Started Syncthing service.
Jun 17 16:07:07 braid syncthing[6690]: 16:07:07 WARNING: chmod /nix/store/nljn752dzyasy3b9pp9bzma98d0x5kxi-mrobbetts: read-only file system
Jun 17 16:07:07 braid syncthing[6690]: [start] 16:07:07 INFO: Generating ECDSA key and certificate for syncthing...
Jun 17 16:07:07 braid systemd[1]: syncthing.service: Main process exited, code=exited, status=1/FAILURE
Jun 17 16:07:07 braid systemd[1]: syncthing.service: Unit entered failed state.
Jun 17 16:07:07 braid systemd[1]: syncthing.service: Failed with result 'exit-code'.
Jun 17 16:07:07 braid systemd[1]: syncthing.service: Service hold-off time over, scheduling restart.
Jun 17 16:07:07 braid systemd[1]: Stopped Syncthing service.
Jun 17 16:07:07 braid systemd[1]: Started Syncthing service.
Jun 17 16:07:07 braid syncthing[6700]: 16:07:07 WARNING: chmod /nix/store/nljn752dzyasy3b9pp9bzma98d0x5kxi-mrobbetts: read-only file system
Jun 17 16:07:07 braid syncthing[6700]: [start] 16:07:07 INFO: Generating ECDSA key and certificate for syncthing...
Jun 17 16:07:07 braid systemd[1]: syncthing.service: Main process exited, code=exited, status=1/FAILURE
Jun 17 16:07:07 braid systemd[1]: syncthing.service: Unit entered failed state.
Jun 17 16:07:07 braid systemd[1]: syncthing.service: Failed with result 'exit-code'.
Jun 17 16:07:07 braid systemd[1]: syncthing.service: Service hold-off time over, scheduling restart.
Jun 17 16:07:07 braid systemd[1]: Stopped Syncthing service.
Jun 17 16:07:07 braid systemd[1]: Started Syncthing service.
Jun 17 16:07:07 braid syncthing[6710]: 16:07:07 WARNING: chmod /nix/store/nljn752dzyasy3b9pp9bzma98d0x5kxi-mrobbetts: read-only file system
Jun 17 16:07:07 braid syncthing[6710]: [start] 16:07:07 INFO: Generating ECDSA key and certificate for syncthing...
Jun 17 16:07:07 braid syncthing[6710]: [start] 16:07:07 FATAL: save cert: open /nix/store/nljn752dzyasy3b9pp9bzma98d0x5kxi-mrobbetts/cert.pem: read-only file system
Jun 17 16:07:07 braid systemd[1]: syncthing.service: Main process exited, code=exited, status=1/FAILURE
Jun 17 16:07:07 braid systemd[1]: syncthing.service: Unit entered failed state.
Jun 17 16:07:07 braid systemd[1]: syncthing.service: Failed with result 'exit-code'.
Jun 17 16:07:07 braid systemd[1]: syncthing.service: Service hold-off time over, scheduling restart.
Jun 17 16:07:07 braid systemd[1]: Stopped Syncthing service.
Jun 17 16:07:07 braid systemd[1]: Started Syncthing service.
Jun 17 16:07:07 braid syncthing[6719]: 16:07:07 WARNING: chmod /nix/store/nljn752dzyasy3b9pp9bzma98d0x5kxi-mrobbetts: read-only file system
Jun 17 16:07:07 braid syncthing[6719]: [start] 16:07:07 INFO: Generating ECDSA key and certificate for syncthing...
Jun 17 16:07:07 braid systemd[1]: syncthing.service: Main process exited, code=exited, status=1/FAILURE
Jun 17 16:07:07 braid systemd[1]: syncthing.service: Unit entered failed state.
Jun 17 16:07:07 braid systemd[1]: syncthing.service: Failed with result 'exit-code'.
Jun 17 16:07:08 braid systemd[1]: syncthing.service: Service hold-off time over, scheduling restart.
Jun 17 16:07:08 braid systemd[1]: Stopped Syncthing service.
Jun 17 16:07:08 braid systemd[1]: syncthing.service: Start request repeated too quickly.
Jun 17 16:07:08 braid systemd[1]: Failed to start Syncthing service.
```
Looking inside the `/etc/systemd/system/syncthing.service`, I see that it is being passed:
`-home=/nix/store/nljn752dzyasy3b9pp9bzma98d0x5kxi-mrobbetts`
and not
`-home=/home/mrobbetts`
as I would expect.

This path seems to be some sort of connection (a symlink?) to my actual home folder, but since it is in the nix store, it is mounted read-only and syncthing cannot create its certificates and whatnot there. Indeed, from the terminal,
```
# touch /nix/store/nljn752dzyasy3b9pp9bzma98d0x5kxi-mrobbetts/blah
touch: cannot touch '/nix/store/nljn752dzyasy3b9pp9bzma98d0x5kxi-mrobbetts/blah': Read-only file system
```
If I run syncthing from the terminal, it starts successfully.
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  16.03.931.2f1174b (Emu)
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  "16.03.931.2f1174b"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16305
