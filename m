From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [fatal urgent buggy] nix openjdk 8 can't run on Linux 2.6.32-431.el6.x86_64
Date: Thu, 26 Jul 2018 01:23:40 +0000
Message-ID: <44070.c407946151@nixpkgs.nixlore.dev>
In-Reply-To: <44070@nixpkgs.nixlore.dev>
References: <44070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44070#issuecomment-407946151
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how to do it? can you offer me more detail?
it''s the same error still
```shell
[op@cms ~] export LD_PRELOAD=/usr/lib64/libc.so
[op@cms ~] bash /nix/store/*-apache-kafka-2.12-1.1.0/bin/kafka-server-start.sh /home/op/my-env/nix.var/data/apache-kafka-2.12-1.1.0/9092/server.properties
ERROR: ld.so: object '/usr/lib64/libc.so' from LD_PRELOAD cannot be preloaded: ignored.
ERROR: ld.so: object '/usr/lib64/libc.so' from LD_PRELOAD cannot be preloaded (invalid ELF header): ignored.
ERROR: ld.so: object '/usr/lib64/libc.so' from LD_PRELOAD cannot be preloaded (invalid ELF header): ignored.

...
..
Caused by: java.io.IOException: Function not implemented
        at sun.nio.ch.IOUtil.fdLimit(Native Method)
        at sun.nio.ch.EPollArrayWrapper.<clinit>(EPollArrayWrapper.java:73)
        ... 23 more
[2018-07-26 09:12:50,198] INFO shutting down (kafka.server.KafkaServer)
[2018-07-26 09:12:50,200] WARN  (kafka.utils.CoreUtils$)
java.lang.NullPointerException
        at kafka.server.KafkaServer.$anonfun$shutdown$6(KafkaServer.scala:569)
        at kafka.utils.CoreUtils$.swallow(CoreUtils.scala:85)
        at kafka.server.KafkaServer.shutdown(KafkaServer.scala:569)
        at kafka.server.KafkaServer.startup(KafkaServer.scala:326)
        at kafka.server.KafkaServerStartable.startup(KafkaServerStartable.scala:38)
        at kafka.Kafka$.main(Kafka.scala:92)
        at kafka.Kafka.main(Kafka.scala)
[2018-07-26 09:12:50,204] INFO shut down completed (kafka.server.KafkaServer)
[2018-07-26 09:12:50,205] ERROR Exiting Kafka. (kafka.server.KafkaServerStartable)
[2018-07-26 09:12:50,206] INFO shutting down (kafka.server.KafkaServer)

```
