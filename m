From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zookeeper 3.4.12 Epoll bug: Function not implemented
Date: Thu, 19 Jul 2018 08:41:09 +0000
Message-ID: <43803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43803
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i install zookeeper 3.4.12 on redhat 6, i occur the follwing error:
the version 3.4.11 is good.
zookeeper 3.4.12 also work on my nixos machines.
```
[op@nn ~] uname -a
Linux nn 2.6.32-431.el6.x86_64 #1 SMP Sun Nov 10 22:19:54 EST 2013 x86_64 x86_64 x86_64 GNU/Linux

[op@nn ~] /nix/store/*-zookeeper-3.4.12/bin/zkServer.sh start-foreground my-env/nix.var/data/zookeeper-3.4.12/2181/zoo.cfg  
ZooKeeper JMX enabled by default
Using config: my-env/nix.var/data/zookeeper-3.4.12/2181/zoo.cfg
Jul 19, 2018 4:29:32 PM sun.rmi.transport.tcp.TCPTransport$AcceptLoop executeAcceptLoop
...
2018-07-19 16:29:32,608 [myid:] - INFO  [main:QuorumPeerConfig@136] - Reading configuration from: my-env/nix.var/data/zookeeper-3.4.12/2181/zoo.cfg
2018-07-19 16:29:32,618 [myid:] - INFO  [main:QuorumPeer$QuorumServer@184] - Resolved hostname: 10.132.37.35 to address: /10.132.37.35
2018-07-19 16:29:32,618 [myid:] - INFO  [main:QuorumPeer$QuorumServer@184] - Resolved hostname: 10.132.37.34 to address: /10.132.37.34
2018-07-19 16:29:32,619 [myid:] - INFO  [main:QuorumPeer$QuorumServer@184] - Resolved hostname: 10.132.37.33 to address: /10.132.37.33
2018-07-19 16:29:32,619 [myid:] - INFO  [main:QuorumPeerConfig@398] - Defaulting to majority quorums
2018-07-19 16:29:32,621 [myid:1] - INFO  [main:DatadirCleanupManager@78] - autopurge.snapRetainCount set to 3
2018-07-19 16:29:32,621 [myid:1] - INFO  [main:DatadirCleanupManager@79] - autopurge.purgeInterval set to 0
2018-07-19 16:29:32,621 [myid:1] - INFO  [main:DatadirCleanupManager@101] - Purge task is not scheduled.
2018-07-19 16:29:32,630 [myid:1] - INFO  [main:QuorumPeerMain@130] - Starting quorum peer
Exception in thread "main" java.lang.ExceptionInInitializerError
        at sun.nio.ch.EPollSelectorImpl.<init>(EPollSelectorImpl.java:69)
        at sun.nio.ch.EPollSelectorProvider.openSelector(EPollSelectorProvider.java:36)
        at java.nio.channels.Selector.open(Selector.java:227)
        at org.apache.zookeeper.server.NIOServerCnxnFactory.<clinit>(NIOServerCnxnFactory.java:48)
        at java.lang.Class.forName0(Native Method)
        at java.lang.Class.forName(Class.java:264)
        at org.apache.zookeeper.server.ServerCnxnFactory.createFactory(ServerCnxnFactory.java:115)
        at org.apache.zookeeper.server.quorum.QuorumPeerMain.runFromConfig(QuorumPeerMain.java:132)
        at org.apache.zookeeper.server.quorum.QuorumPeerMain.initializeAndRun(QuorumPeerMain.java:114)
        at org.apache.zookeeper.server.quorum.QuorumPeerMain.main(QuorumPeerMain.java:81)
Caused by: java.io.IOException: Function not implemented
        at sun.nio.ch.IOUtil.fdLimit(Native Method)
        at sun.nio.ch.EPollArrayWrapper.<clinit>(EPollArrayWrapper.java:73)
        ... 10 more

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43803
