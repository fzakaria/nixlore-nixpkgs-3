From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-containers: fix atomic restart
Date: Wed, 26 Feb 2020 21:07:46 +0000
Message-ID: <80169.rc384765838@nixpkgs.nixlore.dev>
In-Reply-To: <80169.patch.39a972848044@nixpkgs.nixlore.dev>
References: <80169@nixpkgs.nixlore.dev> <80169.patch.39a972848044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80169#discussion_r384765838
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/nixos-container/nixos-container.pl b/pkgs/tools/virtualization/nixos-container/nixos-container.pl
> @@ -34,12 +34,13 @@ sub showHelp {
> [...]
> -       nixos-container stop <container-name>
> -       nixos-container terminate <container-name>
>         nixos-container status <container-name>
>         nixos-container update <container-name>
> +       nixos-container restart <container-name>
> +       nixos-container stop <container-name>  -- shutdown container cleanly, wait until stopped
> +       nixos-container terminate <container-name> -- halt container, like hard poweroff
> +       nixos-container destroy <container-name> -- terminate (halt) container and remove state data

This should move into `nixos/doc/manual/administration/imperative-containers.xml` (if not already there). Why were things reordered?
