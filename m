From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: add database to systemd Requires
Date: Mon, 28 Dec 2026 22:41:25 +0000
Message-ID: <608545.c8166666528@nixpkgs.nixlore.dev>
In-Reply-To: <608545@nixpkgs.nixlore.dev>
References: <608545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608545#issuecomment-8166666528
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will break with `database.type = postgresql` and a remote DB. `After=` with non-existing units is OK, however `requires` breaks hard.

Oh, oops ><
This is a pretty obvious issue that we've somehow overlooked. We'll think of if there is a way to detect locally-running database that isn't ugly-looking, and if there isn't, we suppose we'll close the MR. Thanks for catching it early!

> That being said, is Grafana actually having trouble with stale DB connections? That sounds like an upstream bug.

Stale connections are fine; it's more propagation of stop behavior that interests us. When a database is "obviously" down (on the same host and taken down for maintenance), Grafana doesn't really work. Propagating restarts is not strictly necessary we suppose, though might as well, since services are tightly coupled already.
