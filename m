From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo edit: 0.5.0 -> 0.6.0
Date: Sun, 22 Mar 2020 00:59:42 +0000
Message-ID: <83070.rc396043413@nixpkgs.nixlore.dev>
In-Reply-To: <83070.patch.84ac1d59a8b8@nixpkgs.nixlore.dev>
References: <83070@nixpkgs.nixlore.dev> <83070.patch.84ac1d59a8b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83070#discussion_r396043413
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/cargo-edit/default.nix b/pkgs/tools/package-management/cargo-edit/default.nix
> @@ -4,25 +4,27 @@
> [...]
> +  doCheck = false; # integration tests depend on changing cargo config
> +
>    meta = with lib; {
>      description = "A utility for managing cargo dependencies from the command line";
>      homepage = https://github.com/killercup/cargo-edit;
> -    license = with licenses; [ mit ];
> -    maintainers = with maintainers; [ gerschtli jb55 filalex77 ];
> +    license = with licenses; [ asl20 mit ];

```suggestion
    license = with licenses; [ asl20 /* or */ mit ];
```
By convention, a lot of packages write this scenario like so, to distinguish the case where you have alternate licenses vs. the case where the code is partially licensed under asl20 and partially under mit.  

Not a huge deal, though.
