From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ls4: init at 1.0
Date: Mon, 18 Jan 2021 11:53:43 +0000
Message-ID: <65619.rc559513737@nixpkgs.nixlore.dev>
In-Reply-To: <65619.patch.479011b30148@nixpkgs.nixlore.dev>
References: <65619@nixpkgs.nixlore.dev> <65619.patch.479011b30148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65619#discussion_r559513737
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/ls4/default.nix b/pkgs/applications/science/logic/ls4/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  preBuild = ''
> +    cd core
> +    # These object files were committed into the git repo, perhaps accidentally
> +    # They are also not built by the included Makefile, so we're manually 
> +    # regenerating them here.
> +    rm -f aiger.o
> +    rm -f aiger.o_32

```suggestion
    rm aiger.o aiger.o_32
```
