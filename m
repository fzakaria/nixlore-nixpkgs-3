From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cirq: init at 0.6.1
Date: Thu, 30 Jan 2020 17:36:02 +0000
Message-ID: <78779.rc373092165@nixpkgs.nixlore.dev>
In-Reply-To: <78779.patch.74a0d4dc3cc2@nixpkgs.nixlore.dev>
References: <78779@nixpkgs.nixlore.dev> <78779.patch.74a0d4dc3cc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78779#discussion_r373092165
X-GitHub-Login: timokau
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

Is there some commit from 0.7 that we could cherry-pick instead? Adding a patch is nicer than manually patching, since it will fail to apply once it has reached upstream. Random `sed` invocations tend to stick around, as they don't fail when they aren't necessary anymore.

Also an upstream reference would be nice either way.
