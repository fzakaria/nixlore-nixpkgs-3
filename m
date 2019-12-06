From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phoronix-test-suite: add tests
Date: Fri, 06 Dec 2019 23:15:06 +0000
Message-ID: <75117.rc355068735@nixpkgs.nixlore.dev>
In-Reply-To: <75117.patch.e9007b3e3ebc@nixpkgs.nixlore.dev>
References: <75117@nixpkgs.nixlore.dev> <75117.patch.e9007b3e3ebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75117#discussion_r355068735
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/phoronix-test-suite/tests.nix b/pkgs/tools/misc/phoronix-test-suite/tests.nix
> @@ -0,0 +1,18 @@
> +{ stdenv, phoronix-test-suite }:
> +
> +with phoronix-test-suite;

It is usually discouraged because it makes it obscures where variables come from. It is not hard to figure out in small expressions like this one but `let inherit (phoronix-test-suite) pname version;` might be still preferable to not give `with` any more ground.
