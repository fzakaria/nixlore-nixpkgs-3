From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirakurun: init at 3.3.0
Date: Sun, 09 Aug 2020 10:03:10 +0000
Message-ID: <48740.rc467563289@nixpkgs.nixlore.dev>
In-Reply-To: <48740.rc467176308@nixpkgs.nixlore.dev>
References: <48740@nixpkgs.nixlore.dev> <48740.rc467176308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48740#discussion_r467563289
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -60,6 +60,42 @@ let
> [...]
> +          export PATH="${pkgs.lib.makeBinPath buildInputs}:$PATH"
> +
> +          # the cli flags are taken from package.json
> +          exec ${nodejs}/bin/node --max_old_space_size=512 lib/server.js
> +        '';
> +      in
> +      ''
> +        cp ${wrapperScript} $out/bin/mirakurun

Fixed
