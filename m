From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_PATH is polluted when setting nix.nixPath
Date: Tue, 22 Feb 2022 11:55:58 +0000
Message-ID: <55273.c1047721069@nixpkgs.nixlore.dev>
In-Reply-To: <55273@nixpkgs.nixlore.dev>
References: <55273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55273#issuecomment-1047721069
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a fixed NIX_PATH, I create a symlink in the system so that the path remains the same between activations. Here's what I put in a flake:

```
        {
          nix.nixPath = [
            # Point to a stable path so system updates immediately update
            "nixpkgs=/run/current-system/nixpkgs"
            # Allow using nixos-option to query current config
            "nixos-config=/run/current-system/flake/configuration.nix"
          ];
          system.extraSystemBuilderCmds = ''
            ln -s ${nixpkgs.outPath} $out/nixpkgs
            ln -s ${self.outPath} $out/flake
          '';
          nix.registry.nixpkgs.flake = self.inputs.nixpkgs;
        }
```

As for updating environment variables, see #161358
