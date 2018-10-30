From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.nixos: Add example to inline documentation
Date: Tue, 30 Oct 2018 15:33:29 +0000
Message-ID: <49462.rc229358424@nixpkgs.nixlore.dev>
In-Reply-To: <49462.patch.666e0ab1dd4c@nixpkgs.nixlore.dev>
References: <49462@nixpkgs.nixlore.dev> <49462.patch.666e0ab1dd4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49462#discussion_r229358424
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22097,38 +22097,53 @@ with pkgs;
> [...]
> +
> +             config.services.nginx = {
> +               enable = true;
> +               # ...
> +             };
> +
> +             # This exports a runner for nginx
> +             config.system.build.run-nginx = config.systemd.services.nginx.runner;

This is the first time I see runner. This is well-kept secret.
