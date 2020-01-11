From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-wide: fix more warning related to loaOf deprecation
Date: Sat, 11 Jan 2020 10:16:26 +0000
Message-ID: <77501.rc365512757@nixpkgs.nixlore.dev>
In-Reply-To: <77501.patch.13633bd21ac9@nixpkgs.nixlore.dev>
References: <77501@nixpkgs.nixlore.dev> <77501.patch.13633bd21ac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77501#discussion_r365512757
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -340,18 +340,22 @@ rec {
>              let
>                padWidth = stringLength (toString (length def.value));
>                unnamed = i: unnamedPrefix + fixedWidthNumber padWidth i;
> +              nameAttrs = {

Neat! I didn't think about this.
