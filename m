From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] entangled: 2.4.3 -> 2.10.0 + updated dependencies
Date: Sat, 26 Dec 2026 15:24:04 +0000
Message-ID: <605776.rc5061321445@nixpkgs.nixlore.dev>
In-Reply-To: <605776.patch.203582c20808@nixpkgs.nixlore.dev>
References: <605776@nixpkgs.nixlore.dev> <605776.patch.203582c20808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605776#discussion_r5061321445
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226152404.OwxzirxKGNeaW02zHBDxAll6_EGFwfYJGGYImdRRM6M@z>

> diff --git a/pkgs/by-name/en/entangled/package.nix b/pkgs/by-name/en/entangled/package.nix
> @@ -7,14 +7,14 @@
>  
>  python3Packages.buildPythonApplication (finalAttrs: {
>    pname = "entangled";

```suggestion
  pname = "entangled-cli";
```

On current nixos-unstable, this change is needed due to a new check for Python packages, so that the pname matches what's in pyproject.toml.
