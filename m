From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: fix mysqlReplication test
Date: Mon, 03 Jun 2019 12:25:58 +0000
Message-ID: <61671.c498235136@nixpkgs.nixlore.dev>
In-Reply-To: <61671@nixpkgs.nixlore.dev>
References: <61671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61671#issuecomment-498235136
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated.
New warning:
```
slave2# [   14.918921] mysqld[886]: 2019-06-03 12:18:19 140220142827584 [Warning] Could not increase number of max_open_files to more than 1024 (request: 4182)
slave2# [   14.922583] mysqld[886]: 2019-06-03 12:18:19 140220142827584 [Warning] Changed limits: max_open_files: 1024  max_connections: 151 (was 151)  table_cache: 421 (was 2000)
...
master# [   32.474570] mysqld[869]: 2019-06-03 12:18:19 140316697155328 [Warning] Aborted connection 14 to db: 'unconnected' user: 'replicate' host: 'slave2' (A slave with the same server_uuid/server_id as this slave has co)
```
