From: "adamtulinius" <adamtulinius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZooKeeper clustering broken on 19.03 due to /etc/hosts change
Date: Wed, 13 Mar 2019 10:21:09 +0000
Message-ID: <57566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57566
X-GitHub-Login: adamtulinius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

A working ZooKeeper cluster can't be made on 19.03,  and I think this is the culprit: https://github.com/NixOS/nixpkgs/pull/47241

The problem is that the ZK cluster is defined liked this:
```
server.1=zk1:2888:3888
server.2=zk2:2888:3888
server.3=zk3:2888:3888
```

I'm not 100% sure about the workings of this, and it's seriously badly documented (that is, not at all) by the ZK people, but it seems to fit what I experience.:

ZooKeeper knows which id it has, so it uses the hostname from the corresponding line in the configuration to figure out the external address to bind to. Except that since https://github.com/NixOS/nixpkgs/pull/47241 this will now resolve to `127.0.1.1`, making it bind the leader election port (3888) to that address, which makes it impossible for other nodes to connect to it:

```
$ netstat -nlp
[snip]
tcp        0      0 0.0.0.0:2181            0.0.0.0:*               LISTEN      -                   
tcp        0      0 127.0.1.1:3888          0.0.0.0:*               LISTEN      - 
```

The ZK documentation explicitly says that it will bind to all interfaces for the client port (2181), which is what it's doing, but is vague on what happens with the leader election port (3888), but it does make sense to bind to this specific address, since the cluster communication can then be locked down to a specific separate network if need be.

What other distributions points the hostname to `127.0.1.1`? It seems quite unfortunate. It even makes it impossible to test e.g. whether a service is reachable from the outside by trying to connect to it through its real DNS name (as in `curl myhost` vs `curl localhost`).


ping @oxij (sorry, you made the change, so hoping you can give some insight into this)


### Steps to reproduce

Create a ZooKeeper cluster, and specify the cluster topology using hostnames instead of IP-addresses.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

Not practical (locked down network), but we've currently pinned to
```
{
  "url": "https://github.com/NixOS/nixpkgs-channels/archive/50876481a0127ad885fcbfd48ab24bbacbc26395.tar.gz",
  "rev": "50876481a0127ad885fcbfd48ab24bbacbc26395",
  "date": "2019-03-10T23:40:18+01:00",
  "sha256": "063q2jhi9lf6azbhlrn3cygpaa3n65n3d8g7c1s0vvsj8rxv8b80"
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57566
