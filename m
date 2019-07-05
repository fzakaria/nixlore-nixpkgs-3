From: "dR3b" <dR3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grafana - Migration failed err: pq: relation \"UQE_user_login\" already exists"
Date: Fri, 05 Jul 2019 11:30:22 +0000
Message-ID: <64281.c508729096@nixpkgs.nixlore.dev>
In-Reply-To: <64281@nixpkgs.nixlore.dev>
References: <64281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64281#issuecomment-508729096
X-GitHub-Login: dR3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's correct. Grafana needs a database to store users and dashboards. By default it is configured to use sqlite3. External data sources can be e.g. Prometheus or InfluxDB.

It's no problem for me. In the meantime I have replaced PostgreSQL with MariaDB. The Nix module for MySQL is much better than PostgreSQL...
