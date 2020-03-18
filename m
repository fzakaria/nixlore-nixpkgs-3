From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-mpd: init at version 3.0.0
Date: Wed, 18 Mar 2020 18:53:44 +0000
Message-ID: <80000.c600803359@nixpkgs.nixlore.dev>
In-Reply-To: <80000@nixpkgs.nixlore.dev>
References: <80000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80000#issuecomment-600803359
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The important part is located in the site-packages folder. It is not a standalone application.

Sounds like they should have been included in `python-modules`, and mopidy would have an option of doing something like: `mopidy.withPlugins(ps: with ps; [ mpd iris ... ]);` to ensure they are they are all using the same python interpreter version and get symlinkjoin'd into the same directory (similar to a venv). As it stands, the buildPythonPackage format is "leaking" the packages into the user environment through shellHooks. But it looks like that ship has already sailed.
