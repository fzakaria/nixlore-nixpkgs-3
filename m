From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbstrap: init at 0.36
Date: Tue, 25 Aug 2026 23:22:06 +0000
Message-ID: <551905.rc3858334896@nixpkgs.nixlore.dev>
In-Reply-To: <551905.patch.6d268064887f@nixpkgs.nixlore.dev>
References: <551905@nixpkgs.nixlore.dev> <551905.patch.6d268064887f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551905#discussion_r3858334896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260825232206.NpiVA0xvU9om34TzoCdJ6SDckHVXVxshwHnlxbcse-k@z>

> diff --git a/pkgs/by-name/y4/y4/package.nix b/pkgs/by-name/y4/y4/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeCheckInputs = [
> +    python3Packages.pytestCheckHook
> +  ];
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    changelog = "https://github.com/managarm/y4/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/managarm/y4/releases/tag/${finalAttrs.src.tag}";
```
