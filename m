From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 08 Apr 2020 02:04:02 +0000
Message-ID: <84122.rc405215952@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r405215952
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -136,25 +136,26 @@ in rec {
> [...]
> -          testName = name;
> -        }
> +      {
> +        buildInputs = [ makeWrapper ];
> +        testScript = testScript';
> +        preferLocalBuild = true;
> +        testName = name;
> +      }

1. body `in` doesn't get expanded, which cause the attribut unindented.
2. the multiline string shouldn't be indented?
