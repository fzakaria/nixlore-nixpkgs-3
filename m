From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ntopng: 2.0 -> 3.8
Date: Wed, 06 Nov 2019 13:54:27 +0000
Message-ID: <72862.c550318892@nixpkgs.nixlore.dev>
In-Reply-To: <72862@nixpkgs.nixlore.dev>
References: <72862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72862#issuecomment-550318892
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tried, or taken a look at, the ntopng nixos module (`./nixos/modules/services/networking/ntopng.nix`)? Does it need any changes?

No, I have not tried it.

I am also still a bit confused about the ntopng and ntopng-edge separation and what it means; and why the former needs the mysql / mariasql client library, ie. why it is not simply optional.

> I ask because it mentions redis used for persistent storage, which maybe is something mariadb is used for?

Matter of fact, it does run without mariadb, just like it did before. It is only an option for dumping:
```
[--dump-flows|-F] <mode>            | Dump expired flows. Mode:
                                    | es            Dump in ElasticSearch database
                                    |   Format:
                                    |   es;<mapping type>;<idx name>;<es URL>;<http auth>
                                    |   Example:
                                    |   es;ntopng;ntopng-%Y.%m.%d;http://localhost:9200/_bulk;
                                    |   Notes:
                                    |   The <idx name> accepts the strftime() format.
                                    |   <mapping type>s have been removed starting at
                                    |   ElasticSearch version 6. <mapping type> values whill therefore be
                                    |   ignored when using versions greater than or equal to 6.
                                    |
                                    | logstash      Dump in LogStash engine
                                    |   Format:
                                    |   logstash;<host>;<proto>;<port>
                                    |   Example:
                                    |   logstash;localhost;tcp;5510
                                    |
                                    | mysql         Dump in MySQL database
                                    |   Format:
                                    |   mysql;<host[@port]|socket>;<dbname>;<table name>;<user>;<pw>
                                    |   mysql;localhost;ntopng;flows;root;
                                    |
                                    | mysql-nprobe  Read from an nProbe-generated MySQL database
                                    |   Format:
                                    |   mysql-nprobe;<host|socket>;<dbname>;<prefix>;<user>;<pw>
                                    |   mysql-nprobe;localhost;ntopng;nf;root;
                                    |   Notes:
                                    |    The <prefix> must be the same as used in nProbe.
                                    |    Only one ntopng -i <interface> is allowed.
                                    |    Flows are only read. Dump is assumed to be done by nProbe.
                                    |   Example:
                                    |     ./nprobe ... --mysql="localhost:ntopng:nf:root:root"
                                    |     ./ntopng ... --dump-flows="mysql-nprobe;localhost;ntopng;nf;root;root"
```
