From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elasticsearch run failed with ulimit value too low.
Date: Sun, 22 Jul 2018 12:39:40 +0000
Message-ID: <43967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43967
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have no way to set the ulimit value as i can't find the /etc/security/limits.conf file.
so what's the thing i need to do to resolve this problem

```shell
export ES_HOME=$(compgen -G "/nix/store/*-elasticsearch-6.2.4")
export ES_PATH_CONF=/home/op/my-env/nix.var/data/elasticsearch-6.2.4/9200
/nix/store/*-elasticsearch-6.2.4/bin/elasticsearch -Epath.data=/home/op/my-env/nix.var/data/elasticsearch-6.2.4/9200 -Epath.logs=/home/op/my-env/nix.var/log/elasticsearch-6.2.4/9200
OpenJDK 64-Bit Server VM warning: Cannot open file logs/gc.log due to No such file or directory

[2018-07-22T12:35:20,351][INFO ][o.e.n.Node               ] [192.168.56.101_9200] initializing ...
[2018-07-22T12:35:20,472][INFO ][o.e.e.NodeEnvironment    ] [192.168.56.101_9200] using [1] data paths, mounts [[/ (/dev/disk/by-label/nixos)]], net usable_space [6.9gb], net total_space [9.7gb], types [ext4]
[2018-07-22T12:35:20,473][INFO ][o.e.e.NodeEnvironment    ] [192.168.56.101_9200] heap size [1007.3mb], compressed ordinary object pointers [true]
[2018-07-22T12:35:20,484][INFO ][o.e.n.Node               ] [192.168.56.101_9200] node name [192.168.56.101_9200], node ID [xs1W96JPT3yuOPKPMkuP7w]
[2018-07-22T12:35:20,485][INFO ][o.e.n.Node               ] [192.168.56.101_9200] version[6.2.4], pid[10377], build[ccec39f/2018-04-12T20:37:28.497551Z], OS[Linux/4.14.29/amd64], JVM[Oracle Corporation/OpenJDK 64-Bit Server VM/1.8.0_172/25.172-b11]
[2018-07-22T12:35:20,485][INFO ][o.e.n.Node               ] [192.168.56.101_9200] JVM arguments [-Xms1g, -Xmx1g, -XX:+UseConcMarkSweepGC, -XX:CMSInitiatingOccupancyFraction=75, -XX:+UseCMSInitiatingOccupancyOnly, -XX:+AlwaysPreTouch, -Xss1m, -Djava.awt.headless=true, -Dfile.encoding=UTF-8, -Djna.nosys=true, -XX:-OmitStackTraceInFastThrow, -Dio.netty.noUnsafe=true, -Dio.netty.noKeySetOptimization=true, -Dio.netty.recycler.maxCapacityPerThread=0, -Dlog4j.shutdownHookEnabled=false, -Dlog4j2.disable.jmx=true, -Djava.io.tmpdir=/tmp/elasticsearch.4QxVggNH, -XX:+HeapDumpOnOutOfMemoryError, -XX:+PrintGCDetails, -XX:+PrintGCDateStamps, -XX:+PrintTenuringDistribution, -XX:+PrintGCApplicationStoppedTime, -Xloggc:logs/gc.log, -XX:+UseGCLogFileRotation, -XX:NumberOfGCLogFiles=32, -XX:GCLogFileSize=64m, -Des.path.home=/nix/store/avwwqla1h6v5di5vncm3iyq852sj2k3q-elasticsearch-6.2.4, -Des.path.conf=/home/op/my-env/nix.var/data/elasticsearch-6.2.4/9200]
[2018-07-22T12:35:21,171][INFO ][o.e.p.PluginsService     ] [192.168.56.101_9200] loaded module [aggs-matrix-stats]
[2018-07-22T12:35:21,172][INFO ][o.e.p.PluginsService     ] [192.168.56.101_9200] loaded module [analysis-common]
[2018-07-22T12:35:21,173][INFO ][o.e.p.PluginsService     ] [192.168.56.101_9200] loaded module [ingest-common]
[2018-07-22T12:35:21,173][INFO ][o.e.p.PluginsService     ] [192.168.56.101_9200] loaded module [lang-expression]
[2018-07-22T12:35:21,173][INFO ][o.e.p.PluginsService     ] [192.168.56.101_9200] loaded module [lang-mustache]
[2018-07-22T12:35:21,174][INFO ][o.e.p.PluginsService     ] [192.168.56.101_9200] loaded module [lang-painless]
[2018-07-22T12:35:21,175][INFO ][o.e.p.PluginsService     ] [192.168.56.101_9200] loaded module [mapper-extras]
[2018-07-22T12:35:21,175][INFO ][o.e.p.PluginsService     ] [192.168.56.101_9200] loaded module [parent-join]
[2018-07-22T12:35:21,175][INFO ][o.e.p.PluginsService     ] [192.168.56.101_9200] loaded module [percolator]
[2018-07-22T12:35:21,176][INFO ][o.e.p.PluginsService     ] [192.168.56.101_9200] loaded module [rank-eval]
[2018-07-22T12:35:21,176][INFO ][o.e.p.PluginsService     ] [192.168.56.101_9200] loaded module [reindex]
[2018-07-22T12:35:21,176][INFO ][o.e.p.PluginsService     ] [192.168.56.101_9200] loaded module [repository-url]
[2018-07-22T12:35:21,177][INFO ][o.e.p.PluginsService     ] [192.168.56.101_9200] loaded module [transport-netty4]
[2018-07-22T12:35:21,177][INFO ][o.e.p.PluginsService     ] [192.168.56.101_9200] loaded module [tribe]
[2018-07-22T12:35:21,178][INFO ][o.e.p.PluginsService     ] [192.168.56.101_9200] no plugins loaded
[2018-07-22T12:35:23,398][INFO ][o.e.d.DiscoveryModule    ] [192.168.56.101_9200] using discovery type [zen]
[2018-07-22T12:35:23,972][INFO ][o.e.n.Node               ] [192.168.56.101_9200] initialized
[2018-07-22T12:35:23,972][INFO ][o.e.n.Node               ] [192.168.56.101_9200] starting ...
[2018-07-22T12:35:24,115][INFO ][o.e.t.TransportService   ] [192.168.56.101_9200] publish_address {192.168.56.101:9300}, bound_addresses {192.168.56.101:9300}
[2018-07-22T12:35:24,133][INFO ][o.e.b.BootstrapChecks    ] [192.168.56.101_9200] bound or publishing to a non-loopback address, enforcing bootstrap checks
ERROR: [1] bootstrap checks failed
[1]: max file descriptors [4096] for elasticsearch process is too low, increase to at least [65536]
[2018-07-22T12:35:24,145][INFO ][o.e.n.Node               ] [192.168.56.101_9200] stopping ...
[2018-07-22T12:35:24,199][INFO ][o.e.n.Node               ] [192.168.56.101_9200] stopped
[2018-07-22T12:35:24,201][INFO ][o.e.n.Node               ] [192.168.56.101_9200] closing ...
[2018-07-22T12:35:24,238][INFO ][o.e.n.Node               ] [192.168.56.101_9200] closed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43967
