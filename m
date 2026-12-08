From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.harlequin-snowflake: init at 0.1.0, harlequin: add snowflake adapter
Date: Tue, 08 Dec 2026 14:36:41 +0000
Message-ID: <596192.rc4842394285@nixpkgs.nixlore.dev>
In-Reply-To: <596192.patch.ecd8b5ffe4e8@nixpkgs.nixlore.dev>
References: <596192@nixpkgs.nixlore.dev> <596192.patch.ecd8b5ffe4e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596192#discussion_r4842394285
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208143641.rhiJojqsPxJA7w3HR1aVmJ67NSk27ma2QpfQG4-CsBI@z>

> diff --git a/pkgs/development/python-modules/harlequin-snowflake/default.nix b/pkgs/development/python-modules/harlequin-snowflake/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  # To prevent circular dependency
> +  # as harlequin-snowflake requires harlequin which requires harlequin-snowflake
> +  doCheck = false;
> +  pythonRemoveDeps = [
> +    "harlequin"
> +  ];

```suggestion
  pythonRemoveDeps = [
    # circular dependency
    "harlequin"
  ];
  pythonRelaxDeps = [
    "pandas"
    "snowflake-connector-python"
  ];
  dependencies = [
    pandas
    snowflake-connector-python
  ]
  ++ snowflake-connector-python.optional-dependencies.pandas;

  # Circular dependency with harlequin
  doCheck = false;
```
