From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maestral: 0.4.2 -> 0.6.1
Date: Tue, 10 Dec 2019 05:48:16 +0000
Message-ID: <75417.rc355853409@nixpkgs.nixlore.dev>
In-Reply-To: <75417.patch.0af1d3601449@nixpkgs.nixlore.dev>
References: <75417@nixpkgs.nixlore.dev> <75417.patch.0af1d3601449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75417#discussion_r355853409
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyro5/default.nix b/pkgs/development/python-modules/pyro5/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, serpent
> +, pythonOlder
> +, pytest
> +}:
> +
> +let
> +  # ignore network related tests, which fail in sandbox
> +  ignoredTests = [ "StartNSfunc" "Broadcast" "GetIP" ];

and move into the expression please
```suggestion
  disabledTests = [ "StartNSfunc" "Broadcast" "GetIP" ];
```
