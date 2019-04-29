From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove usage of isNull
Date: Mon, 29 Apr 2019 07:02:11 +0000
Message-ID: <60406.rc279252069@nixpkgs.nixlore.dev>
In-Reply-To: <60406.patch.786f02f7a456@nixpkgs.nixlore.dev>
References: <60406@nixpkgs.nixlore.dev> <60406.patch.786f02f7a456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60406#discussion_r279252069
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/option-usages.nix b/nixos/maintainers/option-usages.nix
> @@ -145,7 +145,7 @@ let
>    displayOptionsGraph =
>       let
>         checkList =
> -         if !(isNull testOption) then [ testOption ]
> +         if (testOption != null) then [ testOption ]

```suggestion
         if testOption != null then [ testOption ]
```
