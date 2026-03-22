From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.connector-x: init at 0.4.5
Date: Sun, 22 Mar 2026 09:35:07 +0000
Message-ID: <478929.rc2971307558@nixpkgs.nixlore.dev>
In-Reply-To: <478929.patch.5e5054189d3b@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev> <478929.patch.5e5054189d3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929#discussion_r2971307558
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260322093507.MobdjX8rkOMtQ6Bci7biyTeRuQRG3fuip8vE9uDpSoQ@z>

> diff --git a/pkgs/development/python-modules/connector-x/default.nix b/pkgs/development/python-modules/connector-x/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +
> +  meta = {
> +    description = "Fastest library to load data from DB to DataFrames in Rust and Python";
> +    homepage = "https://github.com/sfu-db/connector-x";
> +    changelog = "https://github.com/sfu-db/connector-x/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ deimelias ];
> +    mainProgram = "connector-x";

```suggestion
```
To reiterate, I don't think setting `meta.mainProgram` here does anything; because the derivation does not provide any executable (upstream doesn't have one).
