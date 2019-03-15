From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: Add 'confinement' options to systemd.services
Date: Fri, 15 Mar 2019 01:00:31 +0000
Message-ID: <57519.rc265819418@nixpkgs.nixlore.dev>
In-Reply-To: <57519.rc265816474@nixpkgs.nixlore.dev>
References: <57519@nixpkgs.nixlore.dev> <57519.rc265816474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57519#discussion_r265819418
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/systemd-confinement.nix b/nixos/modules/security/systemd-confinement.nix
> @@ -0,0 +1,192 @@
> [...]
> +          <emphasis role="strong">not</emphasis> included in the closure as
> +          well as paths from other options except those listed
> +          above.</para></note>
> +        '';
> +      };
> +
> +      options.confinement.binSh = lib.mkOption {
> +        type = types.nullOr types.path;

Not particularly `dash` but an even more restrictive shell that only allows `/bin/sh -c foo` and only does minimal parsing and no I/O redirection. I use that for my own sandboxed deployments a lot (although it's application-specific, still searching for a better generic solution, some minimal "fake-shell" that can be configured according to some rules), plus even going with dash also has the advantage of having a huge speed boost and it's way more minimal, consider:

```
sh -c 'for i in $(seq 1000); do bash -c :; done'  2.07s user 1.23s system 100% cpu 3.281 total
sh -c 'for i in $(seq 1000); do dash -c :; done'  0.27s user 0.70s system 103% cpu 0.937 total
```
