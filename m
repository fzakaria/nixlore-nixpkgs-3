From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Tue, 24 Nov 2020 14:08:09 +0000
Message-ID: <85810.rc529571479@nixpkgs.nixlore.dev>
In-Reply-To: <85810.patch.9bd0d2fa616c@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.patch.9bd0d2fa616c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r529571479
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manticore/default.nix b/pkgs/development/python-modules/manticore/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    wasm
> +  ] ++ lib.optionals (stdenv.isLinux) [
> +    capstone
> +    pyelftools
> +    unicorn
> +  ];
> +
> +  # Python API is not used in the code, only z3 from PATH

You will want to patch the z3 call sites to explicitly reference the z3 utility. Otherwise there's not guarantee that it will work.
