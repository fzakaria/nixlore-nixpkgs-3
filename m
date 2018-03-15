From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ES_JVM_OPTIONS is ignored with Elasticsearch 6
Date: Thu, 15 Mar 2018 13:29:30 +0000
Message-ID: <37102.c373375621@nixpkgs.nixlore.dev>
In-Reply-To: <37102@nixpkgs.nixlore.dev>
References: <37102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37102#issuecomment-373375621
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another insight: This line https://github.com/NixOS/nixpkgs/blob/3230645c5a6572697f23b4a89c43003774adac09/nixos/modules/services/search/elasticsearch.nix#L169-L171 sets `ES_PATH_CONF` which is [still supported](https://www.elastic.co/guide/en/elasticsearch/reference/6.0/breaking_60_packaging_changes.html#_literal_path_conf_literal_is_no_longer_a_configurable_setting), and here https://github.com/elastic/elasticsearch/blob/v6.1.2/distribution/src/main/resources/bin/elasticsearch#L25-L27 the `jvm.options` under `ES_PATH_CONF` is added to `ES_JVM_OPTIONS`, however [in `parse_jvm_options` that path is kicked out again if it doesn't exist](https://github.com/elastic/elasticsearch/blob/v6.1.2/distribution/src/main/resources/bin/elasticsearch#L19-L23), and on NixOS it doesn't exist: on NixOS the contents of that dir are like

```
# ls -lah /nix/store/l5h2ijhmcfg3rgq53n8879fp7cj15ixz-elasticsearch-config
total 92K
dr-xr-xr-x   3 root root   4.0K Jan  1  1970 .
drwxrwxr-t 559 root nixbld  72K Mar 15 12:00 ..
lrwxrwxrwx   1 root root     79 Jan  1  1970 elasticsearch.yml -> /nix/store/gbrv0mpvmmq16145kpdirbf98dbpsnqj-elasticsearch.yml/elasticsearch.yml
lrwxrwxrwx   1 root root     79 Jan  1  1970 log4j2.properties -> /nix/store/vamxp3gn7nw9xvyb6vzh1fvk1pdrlbfd-log4j2.properties/log4j2.properties
dr-xr-xr-x   2 root root   4.0K Jan  1  1970 scripts
```

so there's no `jvm.options` in there. Until now it was placed at a different path

```
ES_JVM_OPTIONS="/nix/store/7c06x54qs9ms85z86kkzl6dcxwx9i8lb-elasticsearch-6.1.2/config/jvm.options"
```

where `ES_JVM_OPTIONS` is the env var newly ignored in ES 6.

I assume this kicking-out logic is what they mean with

> This environment variable is already used in the packaging to support relocating the configuration files

in [here](https://www.elastic.co/guide/en/elasticsearch/reference/6.0/breaking_60_packaging_changes.html#_literal_es_jvm_options_literal_is_no_longer_supported).
