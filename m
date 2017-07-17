From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add system.copySystemNixpkgs nixos option
Date: Mon, 17 Jul 2017 13:42:33 +0000
Message-ID: <27313.c315759144@nixpkgs.nixlore.dev>
In-Reply-To: <27313@nixpkgs.nixlore.dev>
References: <27313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27313#issuecomment-315759144
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should do this. It has the same problem as `system.copySystemConfiguration`, namely, it's incomplete - it doesn't necessarily capture all Nix inputs, so it doesn't ensure reproducibility. And worse than `system.copySystemConfiguration`, it's rather expensive (and terms of I/O and disk space) because of the full Nixpkgs copy. Every `nixos-rebuild` needs to read the entire Nixpkgs tree.

Also, it doesn't provide a straightforward way to revert to or modify the snapshotted configuration. You would have to manually copy `/run/current-system/nixpkgs`, make it writable etc. And since `.git` is discarded, you can't easily figure out what revision this copy is.

My ideal solution would be to have `nixos-rebuild` use Nix's restricted evaluation mode to ensure that all Nix inputs are known and recorded. I.e.:

* For each Git tree in $NIX_PATH, verify that it's clean (has no uncommitted changes), and record the commit hash.
* For each channel in $NIX_PATH, record the store path or upstream Git commit hash.
* Evaluate/build `<nixpkgs/nixos> -A system` in restricted eval mode. So the evaluation will fail if it tries to access any unrecorded file.
* Store the recorded info about the inputs in some file (e.g. `/run/current-system/inputs.json`). Another possibility would be to automatically generate/update a small Git repo (e.g. in `/etc/nixos/system-configuration`) that uses Git submodules to point to the input repos. This way, the commit hash of the top-level repo unambiguously identifies the configuration, and you can easily clone an entire configuration.
* Provide some command to restore the inputs to a recorded configuration (e.g. do `git checkout <hash>` in every Git input).
