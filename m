From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos: add python testing support
Date: Tue, 29 Oct 2019 15:52:17 +0000
Message-ID: <71684.rc340164611@nixpkgs.nixlore.dev>
In-Reply-To: <71684.patch.ac97edf01336@nixpkgs.nixlore.dev>
References: <71684@nixpkgs.nixlore.dev> <71684.patch.ac97edf01336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71684#discussion_r340164611
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -0,0 +1,275 @@
> [...]
> +        { buildInputs = [ makeWrapper];
> +          testScript = testScript';
> +          preferLocalBuild = true;
> +          testName = name;
> +        }
> +        ''
> +          mkdir -p $out/bin
> +          echo "$testScript" > $out/test-script

Can we run
```
`pylint --errors-only` and `black --check` on `$out/test-script`?
```
