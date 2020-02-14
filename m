From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.bump2version: init at 1.0.0
Date: Fri, 14 Feb 2020 06:46:37 +0000
Message-ID: <80053.rc379272527@nixpkgs.nixlore.dev>
In-Reply-To: <80053.patch.852320010f72@nixpkgs.nixlore.dev>
References: <80053@nixpkgs.nixlore.dev> <80053.patch.852320010f72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80053#discussion_r379272527
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/bump2version/default.nix b/pkgs/applications/version-management/git-and-tools/bump2version/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  # Remove tests that calls bumpversion that is not available at this point.
> +  # That tests work in `nix-shell -f $NIXPKGS -iA python3Packages.bump2version`
> +  patches = [ ./nix_test.patch ]; 
> +
> +  checkInputs = [ pytest testfixtures ];
> +  # X's in pytest are git tests which won't run in sandbox
> +  checkPhase = ''
> +    pytest tests/

instead of the patch, you can just disable through pytest
```suggestion
    pytest tests/ -k 'not usage_string_fork'
```
