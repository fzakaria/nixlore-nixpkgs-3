From: "Blaisorblade" <Blaisorblade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsclient does not work in Nix shells due to changed TMPDIR
Date: Sun, 02 May 2021 17:52:40 +0000
Message-ID: <55201.c830846050@nixpkgs.nixlore.dev>
In-Reply-To: <55201@nixpkgs.nixlore.dev>
References: <55201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55201#issuecomment-830846050
X-GitHub-Login: Blaisorblade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Setting an `emacsclient` alias prefixed by `TPMDIR=/tmp`. This would work as expected, but it would be platform-specific: on macOS for instance, the `TMPDIR` is correctly set both inside and outside Nix shells.

I'm affected by the issue _on Mac_ using direnv — Macs default to a per-user TMPDIR in `/var/folders/...`, but Nix resets TMPDIR to `/tmp`. I see this both using `nix-shell` and when just using `direnv` to load the same configuration.
