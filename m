From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ipfs: 0.4.23 -> 0.5.0
Date: Wed, 13 May 2020 06:11:28 +0000
Message-ID: <86242.c627768218@nixpkgs.nixlore.dev>
In-Reply-To: <86242@nixpkgs.nixlore.dev>
References: <86242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86242#issuecomment-627768218
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I might be in a state close to @Mic92

I just started playing with IPFS, and after my last update it stopped starting saying that I need to migrate.

I just tried to do it manually (running as ipfs), but got some errors when doing it.

---

It seems that the version I have installed right now should be able to do the migration, thanks to #87265 I guess. The `-to <target_version>` flag defaults to 9, which is the highest version it supports (It doesn't even support `--version`).

However, when it runs it fails to find a repo,
```
sudo su ipfs -s (which bash) -c (which fs-repo-migrations)
ipfs migration:  stat /var/lib/ipfs/.ipfs: no such file or directory
```
From the `--help` it doesn't seem I can even point it to somewhere else and there's no manual for the tool either.

According to `/var/lib/ipfs/version` I'm on version 7, but upgrading to 8 didn't worked either.
I seem to be missing the repo,
```
sudo ls -lsa /var/lib/ipfs/
total 64
4 drwxr-xr-x   5 ipfs ipfs  4096 May 12 23:02 .
4 drwxr-xr-x  25 root root  4096 May  9 15:15 ..
24 drwxr-xr-x 936 ipfs ipfs 20480 May 12 22:32 blocks
8 -rw-rw----   1 ipfs ipfs  5403 May 12 22:32 config
8 -rw-------   1 ipfs ipfs  5405 May 12 22:32 config-pre-local-discovery-440372136
4 drwxr-xr-x   2 ipfs ipfs  4096 May 12 22:32 datastore
4 -rw-------   1 ipfs ipfs   190 May  9 15:15 datastore_spec
4 drwx------   2 ipfs ipfs  4096 May  9 15:15 keystore
4 -rw-r--r--   1 ipfs ipfs     2 May  9 15:15 version
```
---

*UPDATE*: After adding `ipfs-migrator` to `environment.systemPackages` I was able to upgrade my (non-existing?) repo with,
```
sudo su ipfs -s (which bash) -c "ipfs daemon"
```
I just killed the daemon after is succeeded migrating and restarted `ipfs-init`and `ipfs`, which started normally.
```
sudo systemctl restart ipfs-init
sudo systemctl restart ipfs
```
