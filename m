From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lorri: init at version unstable-2019-10-30
Date: Tue, 12 Nov 2019 11:07:24 +0000
Message-ID: <72889.rc345144261@nixpkgs.nixlore.dev>
In-Reply-To: <72889.patch.d8fffbc7af61@nixpkgs.nixlore.dev>
References: <72889@nixpkgs.nixlore.dev> <72889.patch.d8fffbc7af61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72889#discussion_r345144261
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/lorri/default.nix b/nixos/tests/lorri/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  testScript = ''
> +    # Copy files over
> +    machine.execute(
> +        """echo '${builtins.readFile ./fake-shell.nix}' > shell.nix"""
> +    )
> +    machine.execute(
> +        """echo '${builtins.readFile ./builder.sh}' > builder.sh"""

same here
