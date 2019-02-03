From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add bazel-remote as a go package and a nixos module
Date: Sun, 03 Feb 2019 17:10:23 +0000
Message-ID: <54996.rc253310535@nixpkgs.nixlore.dev>
In-Reply-To: <54996.patch.37558a2c5c2c@nixpkgs.nixlore.dev>
References: <54996@nixpkgs.nixlore.dev> <54996.patch.37558a2c5c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54996#discussion_r253310535
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bazel-remote.nix b/nixos/modules/services/misc/bazel-remote.nix
> @@ -0,0 +1,146 @@
> [...]
> +        default = null;
> +        description = "Path to a pem encoded certificate file";
> +      };
> +
> +      idleTimeout = mkOption {
> +        type = types.int;
> +        default = 0;
> +        description = "The maximum period in seconds of having received no request after which the server will shut itself down. Disabled by default";

You should indicate that `0` stands for it being disabled.
