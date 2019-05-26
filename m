From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printers: declarative configuration
Date: Sun, 26 May 2019 17:08:35 +0000
Message-ID: <55510.rc287606800@nixpkgs.nixlore.dev>
In-Reply-To: <55510.patch.18a5d23b55d0@nixpkgs.nixlore.dev>
References: <55510@nixpkgs.nixlore.dev> <55510.patch.18a5d23b55d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55510#discussion_r287606800
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -0,0 +1,111 @@
> [...]
> +    ${pkgs.cups}/bin/lpadmin -p '${p.name}' -E ${optionalString (p.location != null) "-L '${p.location}'"} ${optionalString (p.description != null) "-D '${p.description}'"} -v '${p.deviceUri}' -m '${p.model}'
> +  '';
> +  ensureDefaultPrinter = name: ''
> +    ${pkgs.cups}/bin/lpoptions -d '${name}'
> +  '';
> +
> +  forbiddenChars  = str: filter (c: c == "#" || c == "/") (stringToCharacters str) == [];
> +  # TODO: is it possible to combine the forbiddenChars with that regex?

I'm 99% sure it's not possible because `builtins.match` is only POSIX regex, which doesn't support lookahead which I think would be needed for that.
