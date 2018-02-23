From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yarn2nix: Init at 0.1.0
Date: Fri, 23 Feb 2018 11:17:31 +0000
Message-ID: <35340.rc170227304@nixpkgs.nixlore.dev>
In-Reply-To: <35340.patch.8443dd18e2fe@nixpkgs.nixlore.dev>
References: <35340@nixpkgs.nixlore.dev> <35340.patch.8443dd18e2fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35340#discussion_r170227304
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix/default.nix
> @@ -0,0 +1,202 @@
> [...]
> +
> +        mkdir -p $out
> +        cp -r node_modules $out/node_modules
> +        cp -r . $out/node_modules/${pname}
> +        rm -rf $out/node_modules/${pname}/node_modules
> +
> +        mkdir $out/bin
> +        node ${"${src}/nix/fixup_bin.js"} $out ${lib.concatStringsSep " " publishBinsFor_}

maybe fixup_bin.js should be in it's own derivation to avoid needing the yarn2nix source for every mkYarnPackage invocation. it's just a thought
