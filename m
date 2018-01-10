From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reworked Cassandra Module
Date: Wed, 10 Jan 2018 12:12:21 +0000
Message-ID: <31410.c356585096@nixpkgs.nixlore.dev>
In-Reply-To: <31410@nixpkgs.nixlore.dev>
References: <31410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31410#issuecomment-356585096
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made your changes with no success.

In 2.1 the service won't start up:
```
cass0# [   34.548531] cassandra[593]: 11:56:05.207 [main] ERROR o.a.c.config.DatabaseDescriptor - Fatal configuration error
cass0# [   34.570927] cassandra[593]: org.apache.cassandra.exceptions.ConfigurationException: Invalid yaml. Please remove properties [hints_directory] from your cassandra.yal
cass0# [   34.593923] cassandra[593]:   at org.apache.cassandra.config.YamlConfigurationLoader$MissingPropertiesChecker.check(YamlConfigurationLoader.java:162) ~[apache-cass]
cass0# [   34.629808] cassandra[593]:   at org.apache.cassandra.config.YamlConfigurationLoader.loadConfig(YamlConfigurationLoader.java:115) ~[apache-cassandra-2.1.19.jar:2.1]
cass0# [   34.651798] cassandra[593]:   at org.apache.cassandra.config.YamlConfigurationLoader.loadConfig(YamlConfigurationLoader.java:84) ~[apache-cassandra-2.1.19.jar:2.1.]
cass0# [   34.676996] cassandra[593]:   at org.apache.cassandra.config.DatabaseDescriptor.loadConfig(DatabaseDescriptor.java:161) ~[apache-cassandra-2.1.19.jar:2.1.19]
cass0# [   34.694535] cassandra[593]:   at org.apache.cassandra.config.DatabaseDescriptor.<clinit>(DatabaseDescriptor.java:136) ~[apache-cassandra-2.1.19.jar:2.1.19]
cass0# [   34.710877] cassandra[593]:   at org.apache.cassandra.service.CassandraDaemon.setup(CassandraDaemon.java:170) [apache-cassandra-2.1.19.jar:2.1.19]
cass0# [   34.726922] cassandra[593]:   at org.apache.cassandra.service.CassandraDaemon.activate(CassandraDaemon.java:566) [apache-cassandra-2.1.19.jar:2.1.19]
cass0# [   34.742864] cassandra[593]:   at org.apache.cassandra.service.CassandraDaemon.main(CassandraDaemon.java:655) [apache-cassandra-2.1.19.jar:2.1.19]
cass0# [   34.758925] cassandra[593]: Invalid yaml. Please remove properties [hints_directory] from your cassandra.yaml
cass0# [   34.772554] cassandra[593]: Fatal configuration error; unable to start. See log for stacktrace.
```
Same holds for 2.2:
```
cass0# [   33.114325] cassandra[589]: Exception (org.apache.cassandra.exceptions.ConfigurationException) encountered during startup: Invalid yaml. Please remove properties [l
cass0# [   33.147436] cassandra[589]: org.apache.cassandra.exceptions.ConfigurationException: Invalid yaml. Please remove properties [hints_directory] from your cassandra.yal
cass0# [   33.181691] cassandra[589]:   at org.apache.cassandra.config.YamlConfigurationLoader$MissingPropertiesChecker.check(YamlConfigurationLoader.java:146)
cass0# [   33.214966] cassandra[589]:   at org.apache.cassandra.config.YamlConfigurationLoader.loadConfig(YamlConfigurationLoader.java:113)
cass0# [   33.247572] cassandra[589]:   at org.apache.cassandra.config.YamlConfigurationLoader.loadConfig(YamlConfigurationLoader.java:85)
cass0# [   33.275884] cassandra[589]:   at org.apache.cassandra.config.DatabaseDescriptor.loadConfig(DatabaseDescriptor.java:149)
cass0# [   33.295630] cassandra[589]:   at org.apache.cassandra.config.DatabaseDescriptor.<clinit>(DatabaseDescriptor.java:133)
cass0# [   33.311871] cassandra[589]:   at org.apache.cassandra.service.CassandraDaemon.activate(CassandraDaemon.java:507)
cass0# [   33.331679] cassandra[589]:   at org.apache.cassandra.service.CassandraDaemon.main(CassandraDaemon.java:642)
cass0# [   33.350336] cassandra[589]: 11:58:36.802 [main] ERROR o.a.c.service.CassandraDaemon - Exception encountered during startup
cass0# [   33.364875] cassandra[589]: org.apache.cassandra.exceptions.ConfigurationException: Invalid yaml. Please remove properties [hints_directory] from your cassandra.yal
cass0# [   33.381672] cassandra[589]:   at org.apache.cassandra.config.YamlConfigurationLoader$MissingPropertiesChecker.check(YamlConfigurationLoader.java:146) ~[apache-cass]
cass0# [   33.400623] cassandra[589]:   at org.apache.cassandra.config.YamlConfigurationLoader.loadConfig(YamlConfigurationLoader.java:113) ~[apache-cassandra-2.2.11.jar:2.2]
cass0# [   33.417758] cassandra[589]:   at org.apache.cassandra.config.YamlConfigurationLoader.loadConfig(YamlConfigurationLoader.java:85) ~[apache-cassandra-2.2.11.jar:2.2.]
cass0# [   33.434979] cassandra[589]:   at org.apache.cassandra.config.DatabaseDescriptor.loadConfig(DatabaseDescriptor.java:149) ~[apache-cassandra-2.2.11.jar:2.2.11]
cass0: running command: nc -z cass0 9042
cass0# [   33.454675] cassandra[589]:   at org.apache.cassandra.config.DatabaseDescriptor.<clinit>(DatabaseDescriptor.java:133) ~[apache-cassandra-2.2.11.jar:2.2.11]
cass0# [   33.478559] cassandra[589]:   at org.apache.cassandra.service.CassandraDaemon.activate(CassandraDaemon.java:507) [apache-cassandra-2.2.11.jar:2.2.11]
cass0# [   33.497794] cassandra[589]:   at org.apache.cassandra.service.CassandraDaemon.main(CassandraDaemon.java:642) [apache-cassandra-2.2.11.jar:2.2.11]
```
For 3.0 the first test passes (cqlsh) but it seems like cassandra isn't opening up port 7199.

Did those test pass for you?

EDIT: My bad, again! I thought the diff above would be the only changes necessary. I'm going to incorporate the changes of your branch in the next couple of days and see how that works out. Sorry for the noise!
