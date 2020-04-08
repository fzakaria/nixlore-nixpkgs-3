From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 08 Apr 2020 02:05:52 +0000
Message-ID: <84122.rc405216433@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r405216433
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing.nix b/nixos/lib/testing.nix
> @@ -128,11 +127,12 @@ in rec {
> [...]
> -          testName = name;
> -        }
> +      {
> +        buildInputs = [ makeWrapper ];
> +        testScript = testScript';
> +        preferLocalBuild = true;
> +        testName = name;
> +      }

should be indented
