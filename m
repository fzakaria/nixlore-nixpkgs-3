From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Thu, 09 Apr 2020 07:53:06 +0000
Message-ID: <84122.rc406020472@nixpkgs.nixlore.dev>
In-Reply-To: <84122.rc405215952@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev> <84122.rc405215952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r406020472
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

solved by indenting inline lambda function.
