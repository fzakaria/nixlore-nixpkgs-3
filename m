From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add dockerTools test: on top of pulled image
Date: Mon, 05 Mar 2018 20:45:17 +0000
Message-ID: <36352.rc172322427@nixpkgs.nixlore.dev>
In-Reply-To: <36352.patch.bc1e8f95d4c2@nixpkgs.nixlore.dev>
References: <36352@nixpkgs.nixlore.dev> <36352.patch.bc1e8f95d4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36352#discussion_r172322427
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
> @@ -21,19 +21,28 @@ import ./make-test.nix ({ pkgs, ... }: {
> [...]
>        $docker->succeed("docker load --input='${pkgs.dockerTools.examples.bash}'");
> -      $docker->succeed("docker run ${pkgs.dockerTools.examples.bash.imageName} /bin/bash --version");
> +      $docker->succeed("docker run --rm ${pkgs.dockerTools.examples.bash.imageName} /bin/bash --version");
> +      $docker->succeed("docker rmi ${pkgs.dockerTools.examples.bash.imageName}");
>  
>        $docker->succeed("docker load --input='${pkgs.dockerTools.examples.nix}'");
> -      $docker->succeed("docker run ${pkgs.dockerTools.examples.nix.imageName} /bin/nix-store -qR ${pkgs.nix}");
> +      $docker->succeed("docker run --rm ${pkgs.dockerTools.examples.nix.imageName} /bin/nix-store -qR ${pkgs.nix}");

It was not immediately clear to me what this code does without consulting docker manpages; a descriptive comment would be nice.
