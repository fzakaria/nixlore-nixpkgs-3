From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dockerPreloader: preload docker images
Date: Wed, 31 Oct 2018 10:30:52 +0000
Message-ID: <49379.rc229638093@nixpkgs.nixlore.dev>
In-Reply-To: <49379.patch.21bd8c7ff855@nixpkgs.nixlore.dev>
References: <49379@nixpkgs.nixlore.dev> <49379.patch.21bd8c7ff855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49379#discussion_r229638093
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/docker-preloader.nix b/nixos/tests/docker-preloader.nix
> @@ -0,0 +1,27 @@
> [...]
> +        };
> +  };    
> +  testScript = ''
> +    startAll;
> +    
> +    $docker->waitForUnit("sockets.target");
> +    $docker->succeed("docker run nix nix-store --version");
> +    $docker->succeed("docker run bash bash --version");

are we guaranteed that the VM won't access the network to fetch the image?
