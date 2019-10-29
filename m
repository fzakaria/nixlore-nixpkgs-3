From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos: add python testing support
Date: Tue, 29 Oct 2019 21:30:07 +0000
Message-ID: <71684.rc340335428@nixpkgs.nixlore.dev>
In-Reply-To: <71684.rc340164611@nixpkgs.nixlore.dev>
References: <71684@nixpkgs.nixlore.dev> <71684.rc340164611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71684#discussion_r340335428
X-GitHub-Login: tfc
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

`pylint` doesn't recognize the per-machine variables... but `black` works.
