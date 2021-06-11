From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build fails with 8GB space on /tmp - No space left on device
Date: Fri, 11 Jun 2021 18:02:57 +0000
Message-ID: <54707.c859750437@nixpkgs.nixlore.dev>
In-Reply-To: <54707@nixpkgs.nixlore.dev>
References: <54707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54707#issuecomment-859750437
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a single-user nixpgs installation, I think you can just set `TMPDIR` when you build something you know is going to be big, eg `TMPDIR=/var/tmp nix-build ...`. However, for a multi-user installation (eg NixOS) you have to set the env var in `nix-daemon`. The simplest way I've found to do that is to set `nix.envVars.TMPDIR = "/var/tmp";` in `/etc/nixos/configuration.nix`. However, that overrides `TMPDIR` for the entire system, not just for `nix-daemon`, and I don't want that.

**I would like to have a way to set env vars specifically for `nix-daemon`.** Perhaps it could be done using `pre-build-hook` in `/etc/nix/nix.conf` but currently that doesn't support setting env vars, only adding `extra-sandbox-paths`. Another alternative might be to use an overlay that modifies `systemd.services.nix-daemon`. However, neither of these is at all intuitive and I would much prefer to be able to use `nix.envVars` and not have them be added to `environment.sessionVariables`, or to have an additional config option like `nix.daemon.envVars`.
