From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?cassandra_fails_with_=E2=80=9CInvalid_yaml.=E2=80=9D_in_standar?= =?utf-8?q?d_configuration?=
Date: Tue, 07 Nov 2017 08:49:58 +0000
Message-ID: <31349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31349
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Enabling `services.cassandra` without altering any other options fails with the following log:
```
Nov 07 08:33:04 cassandra cassandra-start[372]: Exception (org.apache.cassandra.exceptions.ConfigurationException) encountered during startup: Invalid yaml. Please remove properties [multithreaded_compaction, memtable_flush_queue_size, compaction_preheat_key_cache, in_memory_compaction_limit_in_mb, preheat_kernel_page_cache] from your cassandra.yaml
Nov 07 08:33:04 cassandra cassandra-start[372]: org.apache.cassandra.exceptions.ConfigurationException: Invalid yaml. Please remove properties [multithreaded_compaction, memtable_flush_queue_size, compaction_preheat_key_cache, in_memory_compaction_limit_in_mb, preheat_kernel_page_cache] from your cassandra.yaml
Nov 07 08:33:04 cassandra cassandra-start[372]:         at org.apache.cassandra.config.YamlConfigurationLoader$MissingPropertiesChecker.check(YamlConfigurationLoader.java:188)
Nov 07 08:33:04 cassandra cassandra-start[372]:         at org.apache.cassandra.config.YamlConfigurationLoader.loadConfig(YamlConfigurationLoader.java:119)
```
### Steps to reproduce

Define a container:
``` nix

  containers.cassandra =
    { privateNetwork = true;
      config =
        { config, pkgs, ... }:
        {
          imports =
            [ <nixpkgs/nixos/modules/services/databases/cassandra.nix>
            ];
          services.cassandra.enable = true;
        };
    };
```
Do a rebuild of the system and start the container via `nixos-container start cassandra`.

## Technical details

* System: `17.09.2016.a09358f9c0 (Hummingbird)`
* Nix version: `nix-env (Nix) 1.11.15`
* Nixpkgs version: `17.09.2016.a09358f9c0`
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31349
