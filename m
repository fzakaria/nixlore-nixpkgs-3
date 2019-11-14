From: "curiousleo" <curiousleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lorri: init at version unstable-2019-10-30
Date: Thu, 14 Nov 2019 15:18:08 +0000
Message-ID: <72889.rc346373124@nixpkgs.nixlore.dev>
In-Reply-To: <72889.rc345819770@nixpkgs.nixlore.dev>
References: <72889@nixpkgs.nixlore.dev> <72889.rc345819770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72889#discussion_r346373124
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

Captured this task here: https://github.com/target/lorri/issues/218
