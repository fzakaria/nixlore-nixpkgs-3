From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exoscale-cli: init at 1.12.0
Date: Tue, 05 May 2020 13:44:18 +0000
Message-ID: <86927.rc420119893@nixpkgs.nixlore.dev>
In-Reply-To: <86927.rc420059485@nixpkgs.nixlore.dev>
References: <86927@nixpkgs.nixlore.dev> <86927.rc420059485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86927#discussion_r420119893
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/exoscale-cli/default.nix b/pkgs/tools/admin/exoscale-cli/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    mv go/bin/cli go/bin/exo
> +  '';
> +
> +  meta = {
> +    description = "Command-line tool for everything at Exoscale: compute, storage, dns";
> +    homepage = https://github.com/exoscale/cli;
> +    license = stdenv.lib.licenses.asl20;
> +    maintainers = [ "Sebastian Krohn <sebastian.krohn@exoscale.ch>" ];

Well then, 1st of all welcome aboard :). 2ndly, you should add yourself as a maintainer to `maintainers/maintainer-list.nix`, use https://caius.github.io/github_id/ to get your GitHub id, and make sure that eventually whatever the reviews are, you have 2 commits in this PR:

```
maintainers: add dramaturg
exoscale: init at 1.12.0
```

Oh and use:

```nix
    maintainers = with stdenv.lib.maintainers; [ dramaturg ];
```
