From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pq-cli: fix build by disabling the Python metadata check, remove unused deps
Date: Sat, 26 Dec 2026 04:13:25 +0000
Message-ID: <607478.rc5058737703@nixpkgs.nixlore.dev>
In-Reply-To: <607478.patch.db7b288764b3@nixpkgs.nixlore.dev>
References: <607478@nixpkgs.nixlore.dev> <607478.patch.db7b288764b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607478#discussion_r5058737703
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226041325.2W1XkjrDRZzpCHqc4f94-YdRd3Ju0mnqBIYmhG6r2bA@z>

> diff --git a/pkgs/by-name/pq/pq-cli/package.nix b/pkgs/by-name/pq/pq-cli/package.nix
> @@ -19,19 +19,19 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
>    ];
>  
>    nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
>  
> +  # Python project is called pqcli
> +  dontCheckPythonMetadata = true;
> +
>    passthru.updateScript = nix-update-script { };

That's the default for Python packages.
```suggestion
```
