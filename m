From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-containers: fix atomic restart
Date: Wed, 26 Feb 2020 21:39:41 +0000
Message-ID: <80169.rc384782585@nixpkgs.nixlore.dev>
In-Reply-To: <80169.rc384765838@nixpkgs.nixlore.dev>
References: <80169@nixpkgs.nixlore.dev> <80169.rc384765838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80169#discussion_r384782585
X-GitHub-Login: danbst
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

well, technically yes, but it's fine duplicating it here. No need to consult manual when stopping container.

Things were reordered to group stop/terminate/destroy commands. They do same, but with different nuances.
