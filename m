From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] NixOS: Run Docker containers as declarative systemd services
Date: Tue, 05 Feb 2019 00:35:02 +0000
Message-ID: <55179.rc253701184@nixpkgs.nixlore.dev>
In-Reply-To: <55179.rc253694599@nixpkgs.nixlore.dev>
References: <55179@nixpkgs.nixlore.dev> <55179.rc253694599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55179#discussion_r253701184
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -0,0 +1,148 @@
> [...]
> +        log-driver = mkOption {
> +          type = types.str;
> +          default = "none";
> +          description = ''
> +            Logging driver for the container.  The default of "none" means that
> +            the container's logs will be handled as part of the systemd unit.
> +            Setting this to "journald" will result in duplicate logging, but
> +            the container's logs will be visible to the `docker logs` command.

Updated - I think I got them all.  Need to check whether `<a href="">` is a valid docbook tag here.
