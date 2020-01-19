From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.autoUpgrade causes high cpu and memory load
Date: Sun, 19 Jan 2020 20:52:04 +0000
Message-ID: <77971.c576045613@nixpkgs.nixlore.dev>
In-Reply-To: <77971@nixpkgs.nixlore.dev>
References: <77971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77971#issuecomment-576045613
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.

For a production-machines, a builder-machine is definitely sensible.
But for "normal" machines, this would be too much. I'll try configuring systemd; but I think this could be done directly in configurations.nix.

`--no-fallback` sounds nice, but I cannot find any documentation; there's only some documentation for `--fallback` for nix-env, which should be false by default according to the documentation. Did I miss the relevant documentation, or is the documentation outdated?

So, my enhancement-suggestion would be:
- change NixOS to run autoupdate with a lower priority via "nice" by default
- maybe add an option to "system.autoUpgrade" to limit the CPU-resources to e.g. 1 CPU (if this cannot be done with system.autoUpgrade.flags)
- add something about this (at least for me unexpected) behaviour and solutions to the documentation.
