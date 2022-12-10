From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] azure-cli: init at 2.0.76
Date: Sat, 10 Dec 2022 16:44:25 +0000
Message-ID: <71797.rc1045107121@nixpkgs.nixlore.dev>
In-Reply-To: <71797.rc1044564890@nixpkgs.nixlore.dev>
References: <71797@nixpkgs.nixlore.dev> <71797.rc1044564890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71797#discussion_r1045107121
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/python-packages.nix b/pkgs/tools/admin/azure-cli/python-packages.nix
> @@ -0,0 +1,247 @@
> [...]
> +
> +        src = super.fetchPypi {
> +          inherit (oldAttrs) pname;
> +          inherit version;
> +          sha256 = "1zna5vb887clvpyfp5439vhlz3j4z95blw9r7y86n6cfpzc65fyh";
> +          extension = "zip";
> +        };
> +      });

because they had some weird non pep420 logic to get namespaces to work prior to python2 becoming EOL, so it was necessary for a bit to remove the package as it didn't work with nix store paths.
