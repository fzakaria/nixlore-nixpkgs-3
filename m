From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Mon, 27 Apr 2020 17:44:30 +0000
Message-ID: <85810.rc416019154@nixpkgs.nixlore.dev>
In-Reply-To: <85810.patch.ca9a626d5424@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.patch.ca9a626d5424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r416019154
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyevmasm/default.nix b/pkgs/development/python-modules/pyevmasm/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  propagatedBuildInputs = [ future ];
> +
> +  checkPhase = "python tests/test_EVMAssembler.py";
> +
> +  meta = with lib; {
> +    description = "Ethereum Virtual Machine (EVM) assembler and disassembler";
> +    homepage = "https://github.com/trailofbits/pyevmasm";
> +    license = licenses.agpl3;

```suggestion
    license = licenses.asl20;
```
https://github.com/crytic/pyevmasm/blob/master/LICENSE
