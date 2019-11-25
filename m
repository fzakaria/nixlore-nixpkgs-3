From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add systemd analyze test
Date: Mon, 25 Nov 2019 19:25:56 +0000
Message-ID: <74066.rc350377154@nixpkgs.nixlore.dev>
In-Reply-To: <74066.patch.e36545406679@nixpkgs.nixlore.dev>
References: <74066@nixpkgs.nixlore.dev> <74066.patch.e36545406679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74066#discussion_r350377154
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-analyze.nix b/nixos/tests/systemd-analyze.nix
> @@ -0,0 +1,41 @@
> [...]
> +      sound.enable = true; # needed for the factl test, /dev/snd/* exists without them but udev doesn't care then
> +    };
> +
> +  testScript = ''
> +    machine.wait_for_unit("multi-user.target")
> +
> +    with subtest("Prepare output dir"):
> +        machine.succeed("mkdir systemd-analyze")

I think we can put the equivalent of doing a `mkdir -p $(dirname $dst)` into the`copy_from_vm` function, so we don't have to repeat ourselves.

Also see `nixos/tests/blivet.nix`, which would benefit from that too (if it wouldn't have been broken, see https://github.com/NixOS/nixpkgs/issues/33496).
