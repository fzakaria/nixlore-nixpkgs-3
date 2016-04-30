From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql service: remove redundant services.postgresql.package option
Date: Sat, 30 Apr 2016 10:02:00 +0000
Message-ID: <15098.c215950662@nixpkgs.nixlore.dev>
In-Reply-To: <15098@nixpkgs.nixlore.dev>
References: <15098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15098#issuecomment-215950662
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So after this change, the user that would want to change the package to say, `postgresql92` would need to:
1. Read the source code of the NixOS module to figure out what attributes the module is using in the first place.
2. Carefully pick which one of the `postgresql95` or `postgresql94` should be overridden, depending on their `stateVersion`.
3. Whenever the user wants to upgrade their `stateVersion` for whatever reason, re-do steps 1. and 2. to make sure their override applies to the correct package. Not redoing those steps risks that the service silently starts using the default version for that `stateVersion`.

On top of that, now we have the confusing situation that (say) `pkgs.postgresql94` is referring to some other version of PostgreSQL than 9.4, also leading to things like `pkgs.pgpool94` being silently compiled against some other version of PostgreSQL than 9.4.

How is this an improvement in _any_ way?
