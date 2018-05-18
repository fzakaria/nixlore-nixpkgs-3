From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh: custom config key types
Date: Fri, 18 May 2018 10:52:30 +0000
Message-ID: <40686.rc189232486@nixpkgs.nixlore.dev>
In-Reply-To: <40686.patch.05bc5fed2886@nixpkgs.nixlore.dev>
References: <40686@nixpkgs.nixlore.dev> <40686.patch.05bc5fed2886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40686#discussion_r189232486
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -62,13 +62,37 @@ in
> [...]
> +          replacing it. If the specified value begins with a ‘-’ character, then the specified key types (including wildcards) will
> +          be removed from the default set instead of replacing them.
> +        '';
> +      };
> +
> +      hostKeyAlgorithms  = mkOption {
> +        type = types.str;
> +        default = "+ssh-dss";

and above this one
