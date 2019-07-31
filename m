From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwgen-secure: init at 0.9.1
Date: Wed, 31 Jul 2019 03:26:07 +0000
Message-ID: <65618.rc309025505@nixpkgs.nixlore.dev>
In-Reply-To: <65618.patch.db5aa011b89e@nixpkgs.nixlore.dev>
References: <65618@nixpkgs.nixlore.dev> <65618.patch.db5aa011b89e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65618#discussion_r309025505
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pwgen-secure/default.nix b/pkgs/tools/security/pwgen-secure/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +with python3Packages;
> +
> +buildPythonApplication rec {
> +  pname = "pwgen-secure";
> +  version = "0.9.1";
> +
> +  # it needs `secrets` which was introduced in 3.6
> +  disabled = lib.versionOlder python.version "3.6";

We have `pythonOlder` for this
