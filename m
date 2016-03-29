From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: locate (findutils) database is not being updated
Date: Tue, 29 Mar 2016 12:20:27 +0000
Message-ID: <14294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14294
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info
- Kernel: `Linux 4.5.0`
- System: `16.09pre79424.45a2d9e (Flounder)`
- Nix version: `1.11.2`
- Nixpkgs version: `16.09pre79424.45a2d9e`
## Describe your issue here

The locate database is not being updated despite having `services.locate.enable = true;`

```
$ locate file
locate: warning: database `/var/cache/locatedb' is more than 8 days old (actual age is 42.5 days)
```

```
# systemctl status update-locatedb
● update-locatedb.service - Update Locate Database
   Loaded: loaded (/nix/store/c4skq3hm02v3qhhf6fyv9285n6399gcl-unit-update-locatedb.service/update-locatedb.service; bad; vendor preset: enabled)
   Active: failed (Result: exit-code) since Tue 2016-03-29 14:04:05 CEST; 1min 24s ago
  Process: 14258 ExecStart=/nix/store/rhx6vi4d236w8491i10jdqkdlj9b38cy-unit-script/bin/update-locatedb-start (code=exited, status=1/FAILURE)
 Main PID: 14258 (code=exited, status=1/FAILURE)

Mar 29 14:04:05 wigfrid update-locatedb-start[14258]: /nix/store/zcxyd6kp9hky1hici2bmdlx0zhnwf45p-findutils-4.4.2/bin/find: `/run/systemd/inaccessible': Permission denied
Mar 29 14:04:05 wigfrid update-locatedb-start[14258]: /nix/store/zcxyd6kp9hky1hici2bmdlx0zhnwf45p-findutils-4.4.2/bin/find: `/run/nix/remote-stores': Permission denied
Mar 29 14:04:05 wigfrid update-locatedb-start[14258]: /nix/store/zcxyd6kp9hky1hici2bmdlx0zhnwf45p-findutils-4.4.2/bin/find: `/run/keys': Permission denied
Mar 29 14:04:05 wigfrid update-locatedb-start[14258]: /nix/store/zcxyd6kp9hky1hici2bmdlx0zhnwf45p-findutils-4.4.2/bin/find: `/root': Permission denied
Mar 29 14:04:05 wigfrid update-locatedb-start[14258]: /nix/store/95wmyhk0y60r09b98l6v4vswv5m7xm4q-coreutils-8.25/bin/sort: write failed: 'standard output': Broken pipe
Mar 29 14:04:05 wigfrid update-locatedb-start[14258]: /nix/store/95wmyhk0y60r09b98l6v4vswv5m7xm4q-coreutils-8.25/bin/sort: write error
Mar 29 14:04:05 wigfrid update-locatedb-start[14258]: Failed to generate /var/cache/locatedb.n
Mar 29 14:04:05 wigfrid systemd[1]: update-locatedb.service: Main process exited, code=exited, status=1/FAILURE
Mar 29 14:04:05 wigfrid systemd[1]: update-locatedb.service: Unit entered failed state.
Mar 29 14:04:05 wigfrid systemd[1]: update-locatedb.service: Failed with result 'exit-code'.
```

After deleting `/var/cache/locatedb` I get:

```
# systemctl status update-locatedb
● update-locatedb.service - Update Locate Database
   Loaded: loaded (/nix/store/c4skq3hm02v3qhhf6fyv9285n6399gcl-unit-update-locatedb.service/update-locatedb.service; bad; vendor preset: enabled)
   Active: failed (Result: exit-code) since Tue 2016-03-29 14:06:18 CEST; 9min ago
  Process: 14588 ExecStart=/nix/store/rhx6vi4d236w8491i10jdqkdlj9b38cy-unit-script/bin/update-locatedb-start (code=exited, status=226/NAMESPACE)
 Main PID: 14588 (code=exited, status=226/NAMESPACE)

Mar 29 14:06:18 wigfrid systemd[1]: Started Update Locate Database.
Mar 29 14:06:18 wigfrid systemd[1]: update-locatedb.service: Main process exited, code=exited, status=226/NAMESPACE
Mar 29 14:06:18 wigfrid systemd[1]: update-locatedb.service: Unit entered failed state.
Mar 29 14:06:18 wigfrid systemd[1]: update-locatedb.service: Failed with result 'exit-code'.

```

Finally running `updatedb` manually gives this error:

```
/run/current-system/sw/bin/updatedb: line 278: /nix/store/zcxyd6kp9hky1hici2bmdlx0zhnwf45p-findutils-4.4.2/var/locatedb.n: Read-only file system
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14294
