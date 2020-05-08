From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exoscale-cli: init at 1.12.0
Date: Fri, 08 May 2020 09:58:34 +0000
Message-ID: <86927.rc422056459@nixpkgs.nixlore.dev>
In-Reply-To: <86927.patch.5e337ad90bfc@nixpkgs.nixlore.dev>
References: <86927@nixpkgs.nixlore.dev> <86927.patch.5e337ad90bfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86927#discussion_r422056459
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/exoscale-cli/default.nix b/pkgs/tools/admin/exoscale-cli/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  # because these are passed to "go install" which does not recognize -o
> +  postBuild = ''
> +    mv go/bin/cli go/bin/exo
> +  '';
> +
> +  meta = {
> +    description = "Command-line tool for everything at Exoscale: compute, storage, dns";
> +    homepage    = https://github.com/exoscale/cli;

```suggestion
    homepage    = "https://github.com/exoscale/cli";
```
