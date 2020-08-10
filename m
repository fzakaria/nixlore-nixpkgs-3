From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirakurun: init at 3.3.0
Date: Mon, 10 Aug 2020 13:29:31 +0000
Message-ID: <48740.rc467903588@nixpkgs.nixlore.dev>
In-Reply-To: <48740.rc467622815@nixpkgs.nixlore.dev>
References: <48740@nixpkgs.nixlore.dev> <48740.rc467622815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48740#discussion_r467903588
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -60,6 +60,34 @@ let
> [...]
> +        # XXX: The original mirakurun command uses PM2 to manage the Mirakurun
> +        # server.  However, we invoke the server directly and let systemd
> +        # manage it to avoid complication. This is okay since no features
> +        # unique to PM2 is currently being used.
> +        makeWrapper ${nodejs}/bin/npm $out/bin/mirakurun \
> +          --add-flags "start" \
> +          --run "cd $out/lib/node_modules/mirakurun" \
> +          --prefix PATH : ${pkgs.lib.makeBinPath buildInputs}

Fixed
