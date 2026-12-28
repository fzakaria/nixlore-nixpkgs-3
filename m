From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.docling-slim: 2.145.0 -> 2.159.1
Date: Mon, 28 Dec 2026 16:37:32 +0000
Message-ID: <605155.rc5076285032@nixpkgs.nixlore.dev>
In-Reply-To: <605155.rc5008731778@nixpkgs.nixlore.dev>
References: <605155@nixpkgs.nixlore.dev> <605155.rc5008731778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605155#discussion_r5076285032
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228163732.IhArDZLLbSeyClBeW3inVUcQuujdOTK3I8qbXLhU3x4@z>

> diff --git a/pkgs/development/python-modules/doclang/default.nix b/pkgs/development/python-modules/doclang/default.nix
> @@ -51,10 +51,29 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    "test_cli_migrate_writes_output_file"
> +    "test_cli_validate_reports_archive_errors"
> +    "test_documentation_xml_snippets_are_valid"
> +    "test_validate_valid_document"
> +  ];
> +
> +  disabledTestPaths = [
> +    "tests/test_migration.py"

yes:

If you disable it

```
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
doclang/schematron.py:53: in _default_schematron_validator
    _require_saxonche_backend()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

    def _require_saxonche_backend() -> None:
        """Raise SchematronBackendNotFound when the optional saxonche dependency is missing."""
        try:
            import saxonche  # noqa: F401
        except ImportError as exc:
>           raise SchematronBackendNotFound() from exc
E           doclang.schematron.SchematronBackendNotFound: Schematron validation requires a backend. Install doclang[schematron-saxon] or pass schematron=YourValidator() to validate().
```
