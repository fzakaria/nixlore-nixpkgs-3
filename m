From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-lfs: 1.3.1 -> 2.0.2
Date: Tue, 18 Apr 2017 18:11:11 +0000
Message-ID: <25004.rc112025357@nixpkgs.nixlore.dev>
In-Reply-To: <25004.patch.0830df6239e4@nixpkgs.nixlore.dev>
References: <25004@nixpkgs.nixlore.dev> <25004.patch.0830df6239e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25004#discussion_r112025357
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-lfs/default.nix b/pkgs/applications/version-management/git-lfs/default.nix
> @@ -2,29 +2,27 @@
> [...]
>    '';
>  
>    postInstall = ''
> -    rm -v $bin/bin/{man,script}
> +    rm -v $bin/bin/{man,script,genmakefile}
>    '';
> +
> +  maintainers = [ lib.maintainers.twey ];

this should be in a meta section:

```
meta = {
  maintainers = [ lib.maintainers.twey ];
};
```
It would be also nice to have a homepage attribute as well as license and description their.
