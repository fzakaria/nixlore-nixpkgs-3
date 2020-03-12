From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.EdisonCore: Unbreak
Date: Thu, 12 Mar 2020 02:02:22 +0000
Message-ID: <82360.rc391364417@nixpkgs.nixlore.dev>
In-Reply-To: <82360.patch.2f081e49f31e@nixpkgs.nixlore.dev>
References: <82360@nixpkgs.nixlore.dev> <82360.patch.2f081e49f31e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82360#discussion_r391364417
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1476,4 +1476,22 @@ self: super: {
>  
>    persistent-mysql = dontCheck super.persistent-mysql;
>  
> +  EdisonAPI = appendPatch super.EdisonAPI (pkgs.fetchpatch {

Could you add a comment to both `EdisonAPI` and `EdisonCore` explaining what the patch is for, and when you expect it can be removed?
