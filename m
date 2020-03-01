From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/knot: allow full configuration by nix values
Date: Sun, 01 Mar 2020 20:19:24 +0000
Message-ID: <81460.c593140341@nixpkgs.nixlore.dev>
In-Reply-To: <81460@nixpkgs.nixlore.dev>
References: <81460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81460#issuecomment-593140341
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One idea not yet implemented:
```nix
{
       # Example usage:
       zones.foo = "inline string";
       zones.bar = ./some-file;
       zones.baz = some derivation; # e.g. writeText, fetch* or whatever

       # where implementation might be something like:
       nixConfig.zone = flip mapAttrs zones
            (n: v: {
              storage = "/var/lib/knot";
              file = if isString v then pkgs.writeText n v else v;
            });
}
```
