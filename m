From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: update-locatedb.service cannot create /var/cache
Date: Tue, 22 Mar 2016 23:13:36 +0000
Message-ID: <14132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14132
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed my locatedb hasn't been updated in ~34 days.

The `update-locatedb.service` is failing. Here's the full output: https://gist.github.com/9e59c6591c07f5c824c5.

And for some reason, some of the log lines are missing from that, so here's the systemctl status output for that service: https://gist.github.com/anonymous/133677bd9f946cb62e19.

Relevant lines:

```
Mar 22 02:15:42 chimera update-locatedb-start[30204]: /nix/store/zcxyd6kp9hky1hici2bmdlx0zhnwf45p-findutils-4.4.2/bin/find: `/home/cole/.subversion/auth': Permission denied
Mar 22 02:15:42 chimera update-locatedb-start[30204]: /nix/store/zcxyd6kp9hky1hici2bmdlx0zhnwf45p-findutils-4.4.2/bin/find: `/home/cole/.ssh': Permission denied
Mar 22 02:15:43 chimera update-locatedb-start[30204]: /nix/store/zcxyd6kp9hky1hici2bmdlx0zhnwf45p-findutils-4.4.2/bin/find: `/home/cole/.nixops': Permission denied
Mar 22 02:15:43 chimera update-locatedb-start[30204]: /nix/store/zcxyd6kp9hky1hici2bmdlx0zhnwf45p-findutils-4.4.2/bin/find: `/home/cole/.docker': Permission denied
Mar 22 02:15:44 chimera update-locatedb-start[30204]: /nix/store/95wmyhk0y60r09b98l6v4vswv5m7xm4q-coreutils-8.25/bin/sort: write failed: 'standard output': Broken pipe
Mar 22 02:15:44 chimera update-locatedb-start[30204]: /nix/store/95wmyhk0y60r09b98l6v4vswv5m7xm4q-coreutils-8.25/bin/sort: write error
Mar 22 02:15:44 chimera update-locatedb-start[30204]: Failed to generate /var/cache/locatedb.n
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14132
