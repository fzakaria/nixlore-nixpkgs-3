From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeTest: Only allow test names of up to 50 characters
Date: Tue, 20 Feb 2018 01:49:48 +0000
Message-ID: <35173.rc169202009@nixpkgs.nixlore.dev>
In-Reply-To: <35173.patch.e0737aa8e39c@nixpkgs.nixlore.dev>
References: <35173@nixpkgs.nixlore.dev> <35173.patch.e0737aa8e39c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35173#discussion_r169202009
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing.nix b/nixos/lib/testing.nix
> @@ -78,7 +78,15 @@ rec {
>      } @ t:
>  
>      let
> -      testDriverName = "nixos-test-driver-${name}";
> +      maxTestNameLen = 50;

Can you document here how you came up with 50?
