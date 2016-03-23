From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-locatedb.service cannot create /var/cache
Date: Wed, 23 Mar 2016 18:51:46 +0000
Message-ID: <14132.c200492877@nixpkgs.nixlore.dev>
In-Reply-To: <14132@nixpkgs.nixlore.dev>
References: <14132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14132#issuecomment-200492877
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`update-locatedb.service` has problems on my unstable NixOS system too:

```
# systemctl -l status update-locatedb.service
● update-locatedb.service - Update Locate Database
   Loaded: loaded (/nix/store/j4syy9mzrigxxg05j15b734yp3kz1qp0-unit-update-locatedb.service/update-locatedb.service; bad; vendor preset: enabled)
   Active: failed (Result: exit-code) since Wed 2016-03-23 15:48:57 BRT; 13s ago
  Process: 1766 ExecStart=/nix/store/r0sji1kl4m7ypx0njw9wn5fa1klpnk43-unit-script/bin/update-locatedb-start (code=exited, status=1/FAILURE)
 Main PID: 1766 (code=exited, status=1/FAILURE)

Mar 23 15:48:56 jrm.no-ip.org update-locatedb-start[1766]: /nix/store/zcxyd6kp9hky1hici2bmdlx0zhnwf45p-findutils-4.4.2/bin/find: `/alt/config/hexchat': Permission denied
Mar 23 15:48:56 jrm.no-ip.org update-locatedb-start[1766]: /nix/store/zcxyd6kp9hky1hici2bmdlx0zhnwf45p-findutils-4.4.2/bin/find: `/alt/config/liferea.2014-08-06': Permission denied
Mar 23 15:48:56 jrm.no-ip.org update-locatedb-start[1766]: /nix/store/zcxyd6kp9hky1hici2bmdlx0zhnwf45p-findutils-4.4.2/bin/find: `/alt/config/liferea': Permission denied
Mar 23 15:48:56 jrm.no-ip.org update-locatedb-start[1766]: /nix/store/zcxyd6kp9hky1hici2bmdlx0zhnwf45p-findutils-4.4.2/bin/find: `/alt/lost+found': Permission denied
Mar 23 15:48:57 jrm.no-ip.org update-locatedb-start[1766]: /nix/store/95wmyhk0y60r09b98l6v4vswv5m7xm4q-coreutils-8.25/bin/sort: write failed: 'standard output': Broken pipe
Mar 23 15:48:57 jrm.no-ip.org update-locatedb-start[1766]: /nix/store/95wmyhk0y60r09b98l6v4vswv5m7xm4q-coreutils-8.25/bin/sort: write error
Mar 23 15:48:57 jrm.no-ip.org update-locatedb-start[1766]: Failed to generate /var/cache/locatedb.n
Mar 23 15:48:57 jrm.no-ip.org systemd[1]: update-locatedb.service: Main process exited, code=exited, status=1/FAILURE
Mar 23 15:48:57 jrm.no-ip.org systemd[1]: update-locatedb.service: Unit entered failed state.
Mar 23 15:48:57 jrm.no-ip.org systemd[1]: update-locatedb.service: Failed with result 'exit-code'.
```
