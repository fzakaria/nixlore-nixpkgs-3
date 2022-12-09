From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] azure-cli: init at 2.0.76
Date: Fri, 09 Dec 2022 15:25:39 +0000
Message-ID: <71797.rc1044564890@nixpkgs.nixlore.dev>
In-Reply-To: <71797.patch.acbf80222cfa@nixpkgs.nixlore.dev>
References: <71797@nixpkgs.nixlore.dev> <71797.patch.acbf80222cfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71797#discussion_r1044564890
X-GitHub-Login: Et7f3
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

Why it doesn't use `overrideAzureMgmtPackage` will you accept a PR where I convert those snippet in the more short form ? same remark for `azure-storage-blob`, `azure-storage-common` new packages where added and this pattern is more used instead of `overrideAzureMgmtPackage`.
