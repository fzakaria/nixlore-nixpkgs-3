From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Add Go 1.13
Date: Thu, 26 Sep 2019 02:26:28 +0000
Message-ID: <68135.c535303168@nixpkgs.nixlore.dev>
In-Reply-To: <68135@nixpkgs.nixlore.dev>
References: <68135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68135#issuecomment-535303168
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR w/ x86 fails for 
```
7 package failed to build:
circleci-cli conftest git-lfs packetbeat prometheus prometheus-varnish-exporter wal-g
```
wal-g and packetbeat are broken in mainline, The others build with https://github.com/c00w/nixpkgs/tree/go1_13_3 via downgrades to 1.12

aarch64 fails for
```
18 package failed to build:                                            
awless azure-storage-azcopy circleci-cli conftest filebeat gh-ost git-l
fs heartbeat journalbeat metricbeat nvidia-docker packetbeat pcstat pon
d prometheus prometheus-varnish-exporter serfdom wal-g
```

The failures are already discussed above, or failures already present in master (mostly related to go code calling syscalls not implemented for aarch64)
