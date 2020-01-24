From: "riannucci" <riannucci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyenchant: Fix for darwin/macOS
Date: Fri, 24 Jan 2020 02:07:36 +0000
Message-ID: <78341.rc370446975@nixpkgs.nixlore.dev>
In-Reply-To: <78341.rc370379576@nixpkgs.nixlore.dev>
References: <78341@nixpkgs.nixlore.dev> <78341.rc370379576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78341#discussion_r370446975
X-GitHub-Login: riannucci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyenchant/default.nix b/pkgs/development/python-modules/pyenchant/default.nix
> @@ -13,14 +13,20 @@ buildPythonPackage rec {
>      sha256 = "fc31cda72ace001da8fe5d42f11c26e514a91fa8c70468739216ddd8de64e2a0";
>    };
>  
> -  propagatedBuildInputs = [ pkgs.enchant1 ];
> +  propagatedBuildInputs = [ enchant2 ];
>  
>    patchPhase = let

Done in the latest patchset; Also realized I could consolidate the substituteInPlace invocations into a single invocation.

edit: extra letter
