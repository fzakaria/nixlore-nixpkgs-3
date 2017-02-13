From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PostgreSQL cannot be reloaded in place for routine configuration changes
Date: Mon, 13 Feb 2017 09:31:27 +0000
Message-ID: <5915.c279335337@nixpkgs.nixlore.dev>
In-Reply-To: <5915@nixpkgs.nixlore.dev>
References: <5915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5915#issuecomment-279335337
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't look bad. It might be cleaner to use `PropagatesReloadTo` on the config service, and set `reloadIfChanged` on the config service. That should save an unnecessary reload on initial startup, and avoid querying `systemd` from within that unit, which feels like an antipattern.
