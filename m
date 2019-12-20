From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=F0=9F=9A=A8_New_commits_are_not_being_built_by_Hydra,_and_?= =?utf-8?q?channels_updates_are_stopped_due_to_a_down_database_server._?= =?utf-8?q?=F0=9F=9A=A8?=
Date: Fri, 20 Dec 2019 22:27:37 +0000
Message-ID: <76106.c568110705@nixpkgs.nixlore.dev>
In-Reply-To: <76106@nixpkgs.nixlore.dev>
References: <76106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76106#issuecomment-568110705
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `dd` copy arrived intact:

```
backup# md5sum ./dd
5db3000dc3486a2e701e976bef0c988f  ./dd
```

vs.

```
chef# pv /dev/md127 | md5sum -
 447GiB 0:18:26 [ 413MiB/s] [=================================>] 100%
5db3000dc3486a2e701e976bef0c988f  -
```

Apparently the block device compresses very well:

```
backup# du --apparent-size -h ./dd
448G	./dd

backup# du -h ./dd
99G	./dd
```

I'm also replicating this `dd` backup elsewhere as well:

```
# ssh «remote» 'zfs send -c hydradbrecv/storage@2019-12-20T21:51UTC--dd-only | mbuffer' \
    | mbuffer | zfs recv -s rpool/hydradbstorage
```

---

On to a pg_dumpall based backup. We'll first block external access to postgres via iptables to prevent any services from causing IO and stressing the disk further:

```
ip6tables -I nixos-fw -p tcp --dport 5432 -j DROP -i wg0
ip6tables -I nixos-fw -p tcp --dport 5432 -j DROP
iptables -I nixos-fw -p tcp --dport 5432 -j DROP -i wg0
iptables -I nixos-fw -p tcp --dport 5432 -j DROP
```

then start postgresql and:

```
pg_dumpall | lz4 | mbuffer -q | ssh «remote» 'mbuffer -q | lz4 -d > /hydradbrecv/storage/pg_dumpall.sql'
```
