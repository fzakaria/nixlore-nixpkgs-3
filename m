From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cassandra does not start: Saved cluster name Test Cluster != configured name NixOS Test Cluster
Date: Mon, 17 Jun 2019 23:11:50 +0000
Message-ID: <63388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63388
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

#59179 appears to have changed the default cluster name, breaking existing clusters with the previously default cluster name "Test Cluster"

### Steps to reproduce

Upgrade to nixos master after #59179 was merged and start an existing cassandra 2.2 cluster (or other version? probably not version-specific)

```
-- Logs begin at Thu 2019-05-16 10:29:52 UTC, end at Mon 2019-06-17 23:04:50 UTC. --
Jun 17 23:00:45 HOST systemd[1]: Started Apache Cassandra service.
Jun 17 23:00:45 HOST cassandra[1094]: cat: /etc/ld.so.conf: No such file or directory
Jun 17 23:00:45 HOST cassandra[1094]: cat: '/etc/ld.so.conf.d/*.conf': No such file or directory
Jun 17 23:00:46 HOST cassandra[1094]: OpenJDK 64-Bit Server VM warning: Cannot open file /nix/store/vhdswdkkckl0pn0p7ch35872mmcgkgzl-cassandra-2.2.13/bin/../logs/gc.log due to No such file or directory
Jun 17 23:00:46 HOST cassandra[1094]: INFO  23:00:46 Node configuration:[authenticator=null; authorizer=null; auto_bootstrap=true; auto_snapshot=true; batch_size_fail_threshold_in_kb=50; batch_size_warn_threshold_in_kb=5; batchlog_replay_throttle_in_kb=1024; broadcast_address=null; broadcast_rpc_address=null; cas_contention_timeout_in_ms=50>
Jun 17 23:00:46 HOST cassandra[1094]: INFO  23:00:46 DiskAccessMode 'auto' determined to be mmap, indexAccessMode is mmap
Jun 17 23:00:46 HOST cassandra[1094]: INFO  23:00:46 Global memtable on-heap threshold is enabled at 2028MB
Jun 17 23:00:46 HOST cassandra[1094]: INFO  23:00:46 Global memtable off-heap threshold is enabled at 2028MB
Jun 17 23:00:46 HOST cassandra[1094]: INFO  23:00:46 Hostname: HOST
Jun 17 23:00:46 HOST cassandra[1094]: INFO  23:00:46 JVM vendor/version: OpenJDK 64-Bit Server VM/1.8.0_212
Jun 17 23:00:46 HOST cassandra[1094]: INFO  23:00:46 Heap size: 8506048512/8506048512
Jun 17 23:00:46 HOST cassandra[1094]: INFO  23:00:46 Code Cache Non-heap memory: init = 2555904(2496K) used = 2849600(2782K) committed = 2883584(2816K) max = 251658240(245760K)
Jun 17 23:00:46 HOST cassandra[1094]: INFO  23:00:46 Metaspace Non-heap memory: init = 0(0K) used = 12310816(12022K) committed = 12582912(12288K) max = -1(-1K)
Jun 17 23:00:46 HOST cassandra[1094]: INFO  23:00:46 Compressed Class Space Non-heap memory: init = 0(0K) used = 1512416(1476K) committed = 1572864(1536K) max = 1073741824(1048576K)
Jun 17 23:00:46 HOST cassandra[1094]: INFO  23:00:46 Par Eden Space Heap memory: init = 671088640(655360K) used = 93972112(91769K) committed = 671088640(655360K) max = 671088640(655360K)
Jun 17 23:00:46 HOST cassandra[1094]: INFO  23:00:46 Par Survivor Space Heap memory: init = 83886080(81920K) used = 0(0K) committed = 83886080(81920K) max = 83886080(81920K)
Jun 17 23:00:46 HOST cassandra[1094]: INFO  23:00:46 CMS Old Gen Heap memory: init = 7751073792(7569408K) used = 0(0K) committed = 7751073792(7569408K) max = 7751073792(7569408K)
Jun 17 23:00:46 HOST cassandra[1094]: INFO  23:00:46 Classpath: /nix/store/1fdvg6xmd9ilfl9srfvndx6wcvqyy4hq-cassandra-etc:/nix/store/vhdswdkkckl0pn0p7ch35872mmcgkgzl-cassandra-2.2.13/bin/../build/classes/main:/nix/store/vhdswdkkckl0pn0p7ch35872mmcgkgzl-cassandra-2.2.13/bin/../build/classes/thrift:/nix/store/vhdswdkkckl0pn0p7ch35872mmcgkgzl->
Jun 17 23:00:46 HOST cassandra[1094]: INFO  23:00:46 JVM Arguments: [-ea, -javaagent:/nix/store/vhdswdkkckl0pn0p7ch35872mmcgkgzl-cassandra-2.2.13/bin/../lib/jamm-0.3.0.jar, -XX:+CMSClassUnloadingEnabled, -XX:+UseThreadPriorities, -XX:ThreadPriorityPolicy=42, -Xms8192M, -Xmx8192M, -Xmn800M, -XX:+HeapDumpOnOutOfMemoryError, -Xss256k, -XX:Stri>
Jun 17 23:00:46 HOST cassandra[1094]: WARN  23:00:46 Unable to lock JVM memory (ENOMEM). This can result in part of the JVM being swapped out, especially with mmapped I/O enabled. Increase RLIMIT_MEMLOCK or run Cassandra as root.
Jun 17 23:00:46 HOST cassandra[1094]: WARN  23:00:46 jemalloc shared library could not be preloaded to speed up memory allocations
Jun 17 23:00:46 HOST cassandra[1094]: WARN  23:00:46 JMX is not enabled to receive remote connections. Please see cassandra-env.sh for more info.
Jun 17 23:00:46 HOST cassandra[1094]: WARN  23:00:46 OpenJDK is not recommended. Please upgrade to the newest Oracle Java release
Jun 17 23:00:46 HOST cassandra[1094]: INFO  23:00:46 Initializing SIGAR library
Jun 17 23:00:46 HOST cassandra[1094]: INFO  23:00:46 Checked OS settings and found them configured for optimal performance.
Jun 17 23:00:47 HOST cassandra[1094]: INFO  23:00:47 Initializing system.sstable_activity
Jun 17 23:00:47 HOST cassandra[1094]: INFO  23:00:47 Initializing key cache with capacity of 100 MBs.
Jun 17 23:00:47 HOST cassandra[1094]: INFO  23:00:47 Initializing row cache with capacity of 0 MBs
Jun 17 23:00:47 HOST cassandra[1094]: INFO  23:00:47 Initializing counter cache with capacity of 50 MBs
Jun 17 23:00:47 HOST cassandra[1094]: INFO  23:00:47 Scheduling counter cache save to every 7200 seconds (going to save all keys).
Jun 17 23:00:47 HOST cassandra[1094]: INFO  23:00:47 Initializing system.hints
Jun 17 23:00:47 HOST cassandra[1094]: INFO  23:00:47 Initializing system.compaction_history
Jun 17 23:00:47 HOST cassandra[1094]: INFO  23:00:47 Initializing system.peers
Jun 17 23:00:47 HOST cassandra[1094]: INFO  23:00:47 Initializing system.schema_columnfamilies
Jun 17 23:00:47 HOST cassandra[1094]: INFO  23:00:47 Initializing system.schema_functions
Jun 17 23:00:47 HOST cassandra[1094]: INFO  23:00:47 Initializing system.IndexInfo
Jun 17 23:00:47 HOST cassandra[1094]: INFO  23:00:47 Initializing system.schema_columns
Jun 17 23:00:47 HOST cassandra[1094]: INFO  23:00:47 Initializing system.schema_triggers
Jun 17 23:00:47 HOST cassandra[1094]: INFO  23:00:47 Initializing system.local
Jun 17 23:00:47 HOST cassandra[1094]: INFO  23:00:47 Initializing system.schema_usertypes
Jun 17 23:00:47 HOST cassandra[1094]: INFO  23:00:47 Initializing system.batchlog
Jun 17 23:00:47 HOST cassandra[1094]: INFO  23:00:47 Initializing system.available_ranges
Jun 17 23:00:47 HOST cassandra[1094]: INFO  23:00:47 Initializing system.schema_aggregates
Jun 17 23:00:47 HOST cassandra[1094]: INFO  23:00:47 Initializing system.paxos
Jun 17 23:00:47 HOST cassandra[1094]: INFO  23:00:47 Initializing system.peer_events
Jun 17 23:00:47 HOST cassandra[1094]: INFO  23:00:47 Initializing system.size_estimates
Jun 17 23:00:47 HOST cassandra[1094]: INFO  23:00:47 Initializing system.compactions_in_progress
Jun 17 23:00:47 HOST cassandra[1094]: INFO  23:00:47 Initializing system.schema_keyspaces
Jun 17 23:00:47 HOST cassandra[1094]: INFO  23:00:47 Initializing system.range_xfers
Jun 17 23:00:47 HOST cassandra[1094]: ERROR 23:00:47 Fatal exception during initialization
Jun 17 23:00:47 HOST cassandra[1094]: org.apache.cassandra.exceptions.ConfigurationException: Saved cluster name Test Cluster != configured name NixOS Test Cluster
Jun 17 23:00:47 HOST cassandra[1094]:         at org.apache.cassandra.db.SystemKeyspace.checkHealth(SystemKeyspace.java:735) ~[apache-cassandra-2.2.13.jar:2.2.13]
Jun 17 23:00:47 HOST cassandra[1094]:         at org.apache.cassandra.service.StartupChecks$9.execute(StartupChecks.java:351) ~[apache-cassandra-2.2.13.jar:2.2.13]
Jun 17 23:00:47 HOST cassandra[1094]:         at org.apache.cassandra.service.StartupChecks.verify(StartupChecks.java:109) ~[apache-cassandra-2.2.13.jar:2.2.13]
Jun 17 23:00:47 HOST cassandra[1094]:         at org.apache.cassandra.service.CassandraDaemon.setup(CassandraDaemon.java:168) [apache-cassandra-2.2.13.jar:2.2.13]
Jun 17 23:00:47 HOST cassandra[1094]:         at org.apache.cassandra.service.CassandraDaemon.activate(CassandraDaemon.java:533) [apache-cassandra-2.2.13.jar:2.2.13]
Jun 17 23:00:47 HOST cassandra[1094]:         at org.apache.cassandra.service.CassandraDaemon.main(CassandraDaemon.java:642) [apache-cassandra-2.2.13.jar:2.2.13]
Jun 17 23:00:47 HOST systemd[1]: cassandra.service: Main process exited, code=exited, status=100/n/a
Jun 17 23:00:47 HOST systemd[1]: cassandra.service: Failed with result 'exit-code'.
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.52-hardened, NixOS, 19.09.git.6a57acd (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/var/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63388
