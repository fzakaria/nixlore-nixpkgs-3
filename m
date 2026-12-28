From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: add database to systemd Requires
Date: Mon, 28 Dec 2026 19:40:19 +0000
Message-ID: <608545.r6535523623@nixpkgs.nixlore.dev>
In-Reply-To: <608545@nixpkgs.nixlore.dev>
References: <608545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608545#pullrequestreview-6535523623
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This will break with `database.type = postgresql` and a remote DB. `After=` with non-existing units is OK, however `requires` breaks hard.

That being said, is Grafana actually having trouble with stale DB connections? That sounds like an upstream bug.
