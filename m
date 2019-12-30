From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib: Inherit type for doRename options
Date: Mon, 30 Dec 2019 15:36:21 +0000
Message-ID: <76670.rc362017815@nixpkgs.nixlore.dev>
In-Reply-To: <76670.patch.eaf06f50b45e@nixpkgs.nixlore.dev>
References: <76670@nixpkgs.nixlore.dev> <76670.patch.eaf06f50b45e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76670#discussion_r362017815
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -717,12 +717,15 @@ rec {
>        fromOpt = getAttrFromPath from options;
>        toOf = attrByPath to
>          (abort "Renaming error: option `${showOption to}' does not exist.");
> +      toType = let opt = attrByPath to {} options; in if opt ? "type" then opt.type else null;

```suggestion
      toType = let opt = attrByPath to {} options; in opt.type or null;
```
