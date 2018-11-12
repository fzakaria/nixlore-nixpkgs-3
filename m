From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rmount: init at 1.0.1
Date: Mon, 12 Nov 2018 02:33:41 +0000
Message-ID: <48120.rc232521849@nixpkgs.nixlore.dev>
In-Reply-To: <48120.patch.f0ff0c9313a0@nixpkgs.nixlore.dev>
References: <48120@nixpkgs.nixlore.dev> <48120.patch.f0ff0c9313a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48120#discussion_r232521849
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/rmount/default.nix b/pkgs/tools/filesystems/rmount/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    --prefix PATH : ${lib.makeBinPath [ nmap jq cifs-utils sshfs ]}
> +  '';
> +
> +  meta = {
> +      homepage = "https://github.com/Luis-Hebendanz/rmount";
> +      description = "Remote mount utility which parses a json file";
> +      license = stdenv.lib.licenses.mit;
> +    };

[You probably want to add yourself as maintainer (and to maintainers.nix)](https://nixos.org/nixpkgs/manual/#chap-meta). (Doubly so since in addition to maintaining it here, you seem to be the author!)

You also will need to provide the `platforms` attribute. 

> Hydra builds packages according to the platform specified. If no platform is specified, the package does not have prebuilt binaries.
