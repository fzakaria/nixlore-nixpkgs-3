From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Mon, 29 Apr 2019 10:24:24 +0000
Message-ID: <56265.c487529051@nixpkgs.nixlore.dev>
In-Reply-To: <56265@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#issuecomment-487529051
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This affects NixOS in general, not just containers.
`systemd-tmpfiles-setup.service` has no default `before` ordering with other `systemd.services`.
So we need to add `after = [ "systemd-tmpfiles-setup.service" ];` to all services that use tmpfiles.

Maybe add a `systemd.services.<>.files` option that sets sets the tmpfiles and automatically adds the `after` dependency.
Or, maybe better, add `before = [ "basic.target" ]` to `systemd-tmpfiles-setup.service` so that it runs before all normal services.
