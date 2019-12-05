From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oq: init at 1.0.2
Date: Thu, 05 Dec 2019 21:39:06 +0000
Message-ID: <75042.rc354560596@nixpkgs.nixlore.dev>
In-Reply-To: <75042.patch.c28f6fce9948@nixpkgs.nixlore.dev>
References: <75042@nixpkgs.nixlore.dev> <75042.patch.c28f6fce9948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75042#discussion_r354560596
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/oq/default.nix b/pkgs/development/tools/oq/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0wc1wdvqybgybq09dr78b93mdyvr7avya5w8kffbv8p4i9yyrfn4";
> +  };
> +
> +  buildInputs = [ jq libxml2 ];
> +
> +  crystalBinaries.oq.src = "src/oq_cli.cr";
> +

Use `wrapProgram` in postInstall to create a wrapper that includes the $PATH to jq:

```
postInstall = ''
  wrapProgram "$out/bin/oq" \
    --prefix PATH : "${lib.makeBinPath [ jq ]}"
'';
```
