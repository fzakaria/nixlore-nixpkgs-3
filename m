From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RFC: Move databases from /var/db to /var/lib for 17.09
Date: Tue, 30 May 2017 19:41:45 +0000
Message-ID: <26256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26256
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently some databases store their data in `/var/db` while others store it in `/var/lib`.
So for consistency reason I propose to move all databases to `/var/lib`. One reason for this is that this is the default on most Linux distros, and tools work out of the box. For example the MySQL tools expect the database to be in `/var/lib/mysql` if the path is not explicitly given.

As there are already breaking changes (https://github.com/NixOS/nixpkgs/pull/25931 and https://github.com/NixOS/nixpkgs/pull/25753) in the database area for state version 17.09 I think it might be a good occasion to clean this up.

What do the maintainers think about this?

Databases using `/var/db`:
- Firebird
- ~~PostgreSQL~~ => already moved in #25753
- InfluxDB
- Riak, Riak CS and Stanchion
- MongoDB
- OpenLDAP
- Graphite

Other tools in `/var/db`:
- uhub
- tahoe FS
- Firefox Sync server
- Name service caching daemon (nscd)
- Open vSwitch
- dhcpcd
- reaver-pws
- sudo

Databases already in `/var/lib`:
- HBase
- Redis
- 4store
- Virtuoso
- Cassandra
- CouchDB
- Neo4j
- Clickhouse
- MySQL & MariaDB (#25931)
- PostgreSQL (#25753)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26256
