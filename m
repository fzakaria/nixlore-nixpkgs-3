From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add bazel-remote as a go package and a nixos module
Date: Sun, 03 Feb 2019 17:05:05 +0000
Message-ID: <54996.rc253310317@nixpkgs.nixlore.dev>
In-Reply-To: <54996.patch.37558a2c5c2c@nixpkgs.nixlore.dev>
References: <54996@nixpkgs.nixlore.dev> <54996.patch.37558a2c5c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54996#discussion_r253310317
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bazel-remote.nix b/nixos/modules/services/misc/bazel-remote.nix
> @@ -0,0 +1,146 @@
> [...]
> +          Whether to open ports in the firewall for the server.
> +        '';
> +      };
> +
> +      bind = mkOption {
> +        type = with types; nullOr str;
> +        default = null; # 127.0.0.1
> +        description = "The IP interface to bind to.";

What does `null` represent? Should be in the description.
