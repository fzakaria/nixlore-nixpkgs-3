From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add systemd analyze test
Date: Mon, 25 Nov 2019 20:53:35 +0000
Message-ID: <74066.c558335290@nixpkgs.nixlore.dev>
In-Reply-To: <74066@nixpkgs.nixlore.dev>
References: <74066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74066#issuecomment-558335290
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>+    with subtest("Prepare output dir"):
>+        machine.succeed("mkdir systemd-analyze")
>
>I think we can put the equivalent of doing a `mkdir -p $(dirname $dst)` into the`copy_from_vm` function, so we don't have to repeat ourselves.

This is in-VM directory for `systemd-analyze` output that will later become the original source location for `copy_from_vm`

>Also see `nixos/tests/blivet.nix`, which would benefit from that too (if it wouldn't have been broken, see https://github.com/NixOS/nixpkgs/issues/33496).
