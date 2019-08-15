From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgbouncer: use c-ares for name resolution
Date: Thu, 15 Aug 2019 22:11:00 +0000
Message-ID: <66336.c521815573@nixpkgs.nixlore.dev>
In-Reply-To: <66336@nixpkgs.nixlore.dev>
References: <66336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66336#issuecomment-521815573
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst I just checked on centos from the postgresql.org official repo and it does include c-ares:

```
==============================================================================================================================================================================================================================================
 Package                                                           Arch                                              Version                                                         Repository                                          Size
==============================================================================================================================================================================================================================================
Installing:
 pgbouncer                                                         x86_64                                            1.10.0-1.rhel7                                                  pgdg10                                             167 k
Installing for dependencies:
 c-ares                                                            x86_64                                            1.10.0-3.el7                                                    base                                                78 k
 initscripts                                                       x86_64                                            9.49.46-1.el7                                                   base                                               439 k
 iproute                                                           x86_64                                            4.11.0-14.el7_6.2                                               updates                                            764 k
 iptables                                                          x86_64                                            1.4.21-28.el7                                                   base                                               433 k
 libevent                                                          x86_64                                            2.0.21-4.el7                                                    base                                               214 k
 libmnl                                                            x86_64                                            1.0.3-7.el7                                                     base                                                23 k
 libnetfilter_conntrack                                            x86_64                                            1.0.6-1.el7_3                                                   base                                                55 k
 libnfnetlink                                                      x86_64                                            1.0.1-4.el7                                                     base                                                26 k
 postgresql10-libs                                                 x86_64                                            10.10-1PGDG.rhel7                                               pgdg10                                             356 k
 python2-psycopg2                                                  x86_64                                            2.8.3-1.rhel7                                                   pgdg10                                             169 k
 systemd-sysv                                                      x86_64                                            219-62.el7_6.9                                                  updates                                             84 k
 sysvinit-tools                                                    x86_64                                            2.88-14.dsf.el7                                                 base                                                63 k
Updating for dependencies:
 systemd                                                           x86_64                                            219-62.el7_6.9                                                  updates                                            5.1 M
 systemd-libs                                                      x86_64                                            219-62.el7_6.9                                                  updates                                            408 k

Transaction Summary
==============================================================================================================================================================================================================================================
```

On FreeBSD it is defined as an option: https://svnweb.freebsd.org/ports/head/databases/pgbouncer/Makefile?revision=507877&view=markup#l29 but then the version there is 1.9.0, but then according to the table I linked initially, the c-ares became the best DNS resolution method from version 1.10.0 onward, all other ones has some limitations.
