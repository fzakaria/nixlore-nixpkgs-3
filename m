From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librelane: 3.0.17 -> 3.1.1
Date: Thu, 31 Dec 2026 11:06:05 +0000
Message-ID: <609431.rc5108564210@nixpkgs.nixlore.dev>
In-Reply-To: <609431.patch.ae7420694784@nixpkgs.nixlore.dev>
References: <609431@nixpkgs.nixlore.dev> <609431.patch.ae7420694784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609431#discussion_r5108564210
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231110605.C4iX1E28gYjM49F0LKXDzMG59i4h2enD3sPePpqOTYw@z>

> diff --git a/pkgs/development/python-modules/minitcl/default.nix b/pkgs/development/python-modules/minitcl/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  buildInputs = [ zlib ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  # test the installed module, which has the compiled extension
> +  preCheck = "rm -r minitcl";

```suggestion
  preCheck = ''
    rm -r minitcl
  '';
```
