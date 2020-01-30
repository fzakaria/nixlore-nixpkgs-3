From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cirq: init at 0.6.1
Date: Thu, 30 Jan 2020 19:10:21 +0000
Message-ID: <78779.rc373139086@nixpkgs.nixlore.dev>
In-Reply-To: <78779.rc373092165@nixpkgs.nixlore.dev>
References: <78779@nixpkgs.nixlore.dev> <78779.rc373092165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78779#discussion_r373139086
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cirq/default.nix b/pkgs/development/python-modules/cirq/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    sha256 = "0lhr2dka7vpz9xd6akxphrcv2b3ni2cgjywpc1r7qpqa5mrq1q7f";
> +  };
> +
> +  # Cirq 0.6 requires networkx==2.3 only for qiskit dependency/test, force this to avoid networkx version conflicts
> +  prePatch = ''
> +    substituteInPlace requirements.txt --replace "networkx==2.3" "networkx"
> +
> +    # Fix sympy 1.5 test failures. Should be fixed in v0.7

Tried using fetchpatch earlier. Fails b/c the PR with the patch is based on restructuring some of the tests, so files aren't in the right place.

I'll take a quick stab at 0.7, see what happens.
