From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printers: declarative configuration
Date: Sun, 26 May 2019 17:07:42 +0000
Message-ID: <55510.rc287606767@nixpkgs.nixlore.dev>
In-Reply-To: <55510.patch.18a5d23b55d0@nixpkgs.nixlore.dev>
References: <55510@nixpkgs.nixlore.dev> <55510.patch.18a5d23b55d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55510#discussion_r287606767
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -0,0 +1,111 @@
> [...]
> +  ensurePrinter = p: ''
> +    ${pkgs.cups}/bin/lpadmin -p '${p.name}' -E ${optionalString (p.location != null) "-L '${p.location}'"} ${optionalString (p.description != null) "-D '${p.description}'"} -v '${p.deviceUri}' -m '${p.model}'
> +  '';
> +  ensureDefaultPrinter = name: ''
> +    ${pkgs.cups}/bin/lpoptions -d '${name}'
> +  '';
> +
> +  forbiddenChars  = str: filter (c: c == "#" || c == "/") (stringToCharacters str) == [];

I suggest
```nix
{
  noInvalidChars = str: all (c: c != "#" && c != "/") (stringToCharacters str);
}
```
