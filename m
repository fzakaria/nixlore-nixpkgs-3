From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containers module: Add tmpfs options
Date: Mon, 21 Nov 2016 19:20:12 +0000
Message-ID: <20557.rc88967565@nixpkgs.nixlore.dev>
In-Reply-To: <20557.rc88783096@nixpkgs.nixlore.dev>
References: <20557@nixpkgs.nixlore.dev> <20557.rc88783096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20557#discussion_r88967565
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/containers-tmpfs.nix b/nixos/tests/containers-tmpfs.nix
> @@ -0,0 +1,45 @@
> [...]
> +      virtualisation.writableStore = true;
> +      virtualisation.memorySize = 768;
> +
> +      containers.webserver =
> +        {
> +          autoStart = true;
> +          privateNetwork = true;
> +          tmpfs = [ "/var" ];

Updated the test as requested, it now validated three cases:
Normal mount (/var), nested mount (/var/log while /var) and mounting to a destination that does not exist before.
