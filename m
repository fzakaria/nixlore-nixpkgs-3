From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix firefox sync-server
Date: Tue, 29 Jan 2019 15:51:49 +0000
Message-ID: <54739.rc251892884@nixpkgs.nixlore.dev>
In-Reply-To: <54739.patch.957d0589ad71@nixpkgs.nixlore.dev>
References: <54739@nixpkgs.nixlore.dev> <54739.patch.957d0589ad71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54739#discussion_r251892884
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/syncserver/default.nix b/pkgs/servers/syncserver/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    };
> +  };
> +
> +# buildPythonPackage is necessary for syncserver to work with paster scripts
> +in python.pkgs.buildPythonPackage rec {
> +  pname = "syncserver";
> +  version = "1.8.0";
> +  disabled = ! python.pkgs.isPy27;

not needed
