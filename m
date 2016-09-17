From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pump.io: git-2015-11-09 -> 1.0.0
Date: Sat, 17 Sep 2016 20:39:12 +0000
Message-ID: <18697.rc79291551@nixpkgs.nixlore.dev>
In-Reply-To: <18697@nixpkgs.nixlore.dev>
References: <18697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18697#discussion_r79291551
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/pump.io/node-env.nix b/pkgs/servers/web-apps/pump.io/node-env.nix
> @@ -0,0 +1,296 @@
> [...]
> +      # Provide the dependencies in a development shell through the NODE_PATH environment variable
> +      inherit nodeDependencies;
> +      shellHook = stdenv.lib.optionalString (dependencies != []) ''
> +        export NODE_PATH=$nodeDependencies/lib/node_modules
> +      '';
> +    };
> +in
> +{ inherit buildNodeSourceDist buildNodePackage buildNodeShell; }

We can git rid of a duplicate copy by referencing to the version in pkgs/development/node-packages
