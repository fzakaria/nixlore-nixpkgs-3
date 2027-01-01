From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: add database to systemd Requires
Date: Fri, 01 Jan 2027 14:18:05 +0000
Message-ID: <608545.c8282998283@nixpkgs.nixlore.dev>
In-Reply-To: <608545@nixpkgs.nixlore.dev>
References: <608545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608545#issuecomment-8282998283
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran a few tests. Indeed, `Requires=` with not existing service (e.g. with remote database) fails. However, `PartOf=` unexpectedly works! And it propagates restarts and stops, so it should be alright as a replacement.

> That being said, is Grafana actually having trouble with stale DB connections? That sounds like an upstream bug.

Seems like it's less of a "bug" and more of a "known limitation": if the database is down, Grafana just bricks completely on every page. A bit of a log to demonstrate:

```
Jan 01 14:13:40 cloudberry grafana[548293]: t=2027-01-01T14:13:40.13724234Z level=error caller=logger.go:242 time=2027-01-01T14:13:40.137130999Z msg="poller get latest resource version" logger=sql-resource-server err="begin: dial unix /run/postgresql/.s.PGSQL.5432: connect: no such file or directory"
Jan 01 14:13:40 cloudberry grafana[548293]: t=2027-01-01T14:13:40.239133109Z level=error caller=logger.go:242 time=2027-01-01T14:13:40.239111268Z msg="poller get latest resource version" logger=sql-resource-server err="begin: dial unix /run/postgresql/.s.PGSQL.5432: connect: no such file or directory"
Jan 01 14:13:40 cloudberry grafana[548293]: logger=resource-server traceID=3d8ba0be9afcccc13c8540ebff0533b1 t=2027-01-01T14:13:40.239227026Z level=error msg="server error: server.list" group=rules.alerting.grafana.app resource=rulesequences namespace= name= code=500 error="begin: dial unix /run/postgresql/.s.PGSQL.5432: connect: no such file or directory"
Jan 01 14:13:40 cloudberry grafana[548293]: logger=ngalert.scheduler t=2027-01-01T14:13:40.250559393Z level=error msg="Failed to update alert rules" error="failed to get rule sequences: listing rule sequences: begin: dial unix /run/postgresql/.s.PGSQL.5432: connect: no such file or directory"
Jan 01 14:13:40 cloudberry grafana[548293]: t=2027-01-01T14:13:40.339971021Z level=error caller=logger.go:242 time=2027-01-01T14:13:40.339858188Z msg="poller get latest resource version" logger=sql-resource-server err="begin: dial unix /run/postgresql/.s.PGSQL.5432: connect: no such file or directory"
Jan 01 14:13:40 cloudberry grafana[548293]: t=2027-01-01T14:13:40.441297797Z level=error caller=logger.go:242 time=2027-01-01T14:13:40.441281175Z msg="poller get latest resource version" logger=sql-resource-server err="begin: dial unix /run/postgresql/.s.PGSQL.5432: connect: no such file or directory"
```
