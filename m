From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lorri: init at version unstable-2019-10-30
Date: Wed, 13 Nov 2019 15:20:00 +0000
Message-ID: <72889.rc345819770@nixpkgs.nixlore.dev>
In-Reply-To: <72889.patch.d8fffbc7af61@nixpkgs.nixlore.dev>
References: <72889@nixpkgs.nixlore.dev> <72889.patch.d8fffbc7af61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72889#discussion_r345819770
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/lorri/default.nix b/nixos/tests/lorri/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +        "cp '${./fake-shell.nix}' shell.nix"
> +    )
> +    machine.succeed(
> +        "cp '${./builder.sh}' builder.sh"
> +    )
> +
> +    # Start the daemon and wait until it is ready
> +    machine.execute("lorri daemon > lorri.stdout 2> lorri.stderr &")

At least according to previous discussions, we don't really want to run lorri as the `root` user, do we?

I'd suggest to import `./common/user-account.nix`, and run it as alice or bob.

We also don't test the socket activation at all. I propose starting and forking the daemon manually should be done for `alice`, and `bob` should rely on systemd socket activation. WDYT?
