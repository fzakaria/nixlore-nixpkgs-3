From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyproject-fmt: init at 2.30.6
Date: Sat, 14 Nov 2026 01:00:26 +0000
Message-ID: <572204.rc4570409288@nixpkgs.nixlore.dev>
In-Reply-To: <572204.patch.10dbecef745c@nixpkgs.nixlore.dev>
References: <572204@nixpkgs.nixlore.dev> <572204.patch.10dbecef745c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572204#discussion_r4570409288
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114010026.Z1utOy_mFjsO4D-XgRNjZC0p7vGuhxrfDZFNC-CEm6Q@z>

> diff --git a/pkgs/by-name/py/pyproject-fmt/package.nix b/pkgs/by-name/py/pyproject-fmt/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    cp -r ../toml-fmt-common/src/toml_fmt_common "$vendor/"
> +  '';
> +
> +  nativeCheckInputs = with python3Packages; [
> +    pytestCheckHook
> +    pytest-mock
> +    trove-classifiers
> +  ];

```suggestion
  nativeCheckInputs = [
    versionCheckHook
  ] ++ (with python3Packages; [
    pytestCheckHook
    pytest-mock
    trove-classifiers
  ]);
```
`versionCheckHook` goes in `nativeCheckInputs` when using `buildPython{Package,Application}`.
