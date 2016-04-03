From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild dry-run` should sort by package name, not path
Date: Sun, 03 Apr 2016 21:31:52 +0000
Message-ID: <14324.c205059468@nixpkgs.nixlore.dev>
In-Reply-To: <14324@nixpkgs.nixlore.dev>
References: <14324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14324#issuecomment-205059468
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `dry-build` command is mainly a tool to be used when making changes to the configuration, to get a feel for the implications of the change. Updating via `nixos-rebuild` is an all-or-nothing deal, so I don't see how the ordering of the outputs is of any importance.

Furthermore, `nixos-rebuild` doesn't do any sorting, so you'd either have to add a bunch of logic to the shell script or fix the underlying tooling (which would make this a Nix issue). This is simply not worth it, in my opinion.

Now, whether we need better ways of communicating changes between channel updates or whatever is a broader discussion, but the `nixos-rebuild` tool's `dry-build` command isn't the place to start.
