From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mesos: services definitions
Date: Wed, 27 Aug 2014 13:56:05 +0000
Message-ID: <3802.c53575495@nixpkgs.nixlore.dev>
In-Reply-To: <3802@nixpkgs.nixlore.dev>
References: <3802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3802#issuecomment-53575495
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get some stack trace: 

```
Aug 27 15:52:00 mesos mesos-master[589]: I0827 15:52:00.105468   590 group.cpp:3
Aug 27 15:52:00 mesos mesos-master[589]: I0827 15:52:00.105481   590 group.cpp:7
Aug 27 15:52:00 mesos mesos-master[589]: I0827 15:52:00.105486   590 group.cpp:3
Aug 27 15:52:15 mesos mesos-master[589]: F0827 15:52:15.062132   589 master.cpp:
Aug 27 15:52:15 mesos mesos-master[589]: *** Check failure stack trace: ***
Aug 27 15:52:15 mesos mesos-master[589]: @     0x7f6bff85d7dd  google::LogMessag
Aug 27 15:52:15 mesos mesos-master[589]: @     0x7f6bff85f51c  google::LogMessag
Aug 27 15:52:15 mesos mesos-master[589]: @     0x7f6bff85d3cc  google::LogMessag
Aug 27 15:52:15 mesos mesos-master[589]: @     0x7f6bff85fe19  google::LogMessag
Aug 27 15:52:15 mesos mesos-master[589]: @     0x7f6bff395fbd  mesos::internal::
Aug 27 15:52:15 mesos mesos-master[589]: @           0x41b623  main
Aug 27 15:52:15 mesos mesos-master[589]: @     0x7f6bfcb1585d  __libc_start_main
Aug 27 15:52:15 mesos mesos-master[589]: @           0x41cc8d  (unknown)
```

master.zk was set to "zk://127.0.0.1:${toString config.services.zookeeper.port}/mesos"
