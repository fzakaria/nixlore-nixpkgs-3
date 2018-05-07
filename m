From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unixtools: refactor for less redundancy
Date: Mon, 07 May 2018 18:13:22 +0000
Message-ID: <40134.rc186503246@nixpkgs.nixlore.dev>
In-Reply-To: <40134.rc186503040@nixpkgs.nixlore.dev>
References: <40134@nixpkgs.nixlore.dev> <40134.rc186503040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40134#discussion_r186503246
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/unix-tools.nix b/pkgs/top-level/unix-tools.nix
> @@ -27,126 +26,122 @@ let
> [...]
> +    };
> +    ifconfig = {
> +      linux = pkgs.nettools;
> +      darwin = pkgs.darwin.network_cmds;
> +    };
> +    logger = {
> +      linux = pkgs.utillinux;
> +      darwin = more_compat;

Yeah, right you are, it was an accidental paste and I mistook it for an accidental deletion
