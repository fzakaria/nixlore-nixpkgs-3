From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] secretstorage init at version 2.3.1
Date: Sun, 03 Sep 2017 03:28:25 +0000
Message-ID: <28916.rc136707615@nixpkgs.nixlore.dev>
In-Reply-To: <28916.patch.ab2881a4754e@nixpkgs.nixlore.dev>
References: <28916@nixpkgs.nixlore.dev> <28916.patch.ab2881a4754e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28916#discussion_r136707615
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/secretstorage/default.nix b/pkgs/development/python-modules/secretstorage/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "secretstorage";
> +  version = "2.3.1";
> +  name = "${pname}-${version}";
> +
> +  src = pkgs.fetchFromGitHub {
> +    owner = "mitya57";
> +    repo = "secretstorage";
> +    rev = "2636a47b45aff51a21dfaf1cbd9f1f3c1347f7f4";

This should just be `"${version}"`. And note the sha256 will therefore also change.
