From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Checked maintainers
Date: Fri, 13 Mar 2020 13:34:37 +0000
Message-ID: <82461.rc392230060@nixpkgs.nixlore.dev>
In-Reply-To: <82461.rc392178468@nixpkgs.nixlore.dev>
References: <82461@nixpkgs.nixlore.dev> <82461.rc392178468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82461#discussion_r392230060
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -93,7 +93,10 @@ rec {
>              res set._definedNames
>          else
>            res;
> -      result = { inherit options config; };
> +      result = {
> +        inherit options;
> +        config = removeAttrs config [ "_module" ];

Perhaps we can return it directly from `evalModules`? So we don't have `(evalModules {}).config._module` but `(evalModules {})._module`?
It still hides the args of submodules, but that can be solved by exposing it temporarily per case.
Seems acceptable that way. 
So only these things are left iiuc.
 - Could you make a separate issue or PR for that clean-up? It's not needed for the goal of this PR.
 - This PR needs to move the validation to the test suite. (Converting to JSON is not necessary now; nice to have)
 - Graham's concern about id correctness
