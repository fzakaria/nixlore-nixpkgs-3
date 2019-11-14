From: "curiousleo" <curiousleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lorri: init at version unstable-2019-10-30
Date: Thu, 14 Nov 2019 12:33:19 +0000
Message-ID: <72889.rc346285780@nixpkgs.nixlore.dev>
In-Reply-To: <72889.rc345819770@nixpkgs.nixlore.dev>
References: <72889@nixpkgs.nixlore.dev> <72889.rc345819770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72889#discussion_r346285780
X-GitHub-Login: curiousleo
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

My thinking:
```
no test < current test < what you're proposing
```
Unfortunately I can't get your proposal to work! So I'm inclined to merge now with the test as-is, and improve on the test in a follow-up.
