From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldgallery: init at 2.0
Date: Sat, 02 May 2020 16:15:13 +0000
Message-ID: <86599.rc418976982@nixpkgs.nixlore.dev>
In-Reply-To: <86599.patch.0f005c213275@nixpkgs.nixlore.dev>
References: <86599@nixpkgs.nixlore.dev> <86599.patch.0f005c213275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86599#discussion_r418976982
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/ldgallery/viewer/generate.sh b/pkgs/tools/graphics/ldgallery/viewer/generate.sh
> @@ -0,0 +1,23 @@
> [...]
> +  --node-env ../../../../development/node-packages/node-env.nix \
> +  --development \
> +  --input ./package.json \
> +  --lock ./package-lock.json \
> +  --output node-packages.nix \
> +  --composition node-composition.nix
> +
> +rm package.json package-lock.json

Here I have two problems that prevent me from simply adding the "viewer" part to the common list of node packages in pkgs/development/node-packages/node-packages-12.json:

* node2nix/npm doesn't allow importing projects from a sub-directory in a repository (https://github.com/svanderburg/node2nix/issues/177), so I have to manually extract the package.json and package-lock.json files and run node2nix on those.
* Building the package (which uses TypeScript and WebPack) also requires downloading development dependencies with the "--development" option when calling node2nix, which isn't used for the common list of node packages.

Keeping this package separate with a generate.sh script seems to be an acceptable option to work around those issues.
