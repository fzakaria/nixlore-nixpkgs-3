From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fava: 1.10 -> 1.11
Date: Sat, 07 Sep 2019 14:31:09 +0000
Message-ID: <68165.rc321971166@nixpkgs.nixlore.dev>
In-Reply-To: <68165.rc321686219@nixpkgs.nixlore.dev>
References: <68165@nixpkgs.nixlore.dev> <68165.rc321686219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68165#discussion_r321971166
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/fava/default.nix b/pkgs/applications/office/fava/default.nix
> @@ -28,6 +27,11 @@ buildPythonApplication rec {
>        simplejson
>      ];
>  
> +  # CLI test expects fava on $PATH.  Not sure why static_url fails.
> +  checkPhase = ''
> +    py.test tests -k 'not cli and not static_url'

I confirmed that running fava from the cli works. And I figured out why the test for `static_url` fails: it [looks for files](https://github.com/beancount/fava/blob/v1.11/tests/test_application.py#L148-L149) that are [not included](https://github.com/beancount/fava/blob/v1.11/MANIFEST.in#L6-L8) in the PyPI archive.

You're right it won't work with Nix, though. How about something like this (untested)?

```python
    file_path = os.path.join(app.static_folder, filename)
    nix_store = "@storeDir@" # substituted with builtins.storeDir
    if os.path.commonpath([file_path, nix_store]) == nix_store:
        # Use the store hash for cache busting for files in the Nix store
        # (hopefully all of them).
        values["nixhash"] = os.path.relpath(file_path, nix_store)[:32]
```
