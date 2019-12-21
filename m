From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: refactor with a wrapper
Date: Sat, 21 Dec 2019 15:08:32 +0000
Message-ID: <75247.rc360653467@nixpkgs.nixlore.dev>
In-Reply-To: <75247.patch.d467c59825b9@nixpkgs.nixlore.dev>
References: <75247@nixpkgs.nixlore.dev> <75247.patch.d467c59825b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75247#discussion_r360653467
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
> @@ -1,41 +1,36 @@
> [...]
> -        default = true;
> -        example = "false";
> -        description = ''
> -          Make use of the base wrapper to execute extra session commands
> -          and prepend a dbus-run-session to the sway command.
> +    options =
> +      let
> +        mkWrapperFeature  = default: description: mkOption {

Thought this could be useful to avoid mistakes and redundancy. Also e.g. `example = "false";` didn't need any quoting.
