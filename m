From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefer-fetch-remote: an overlay to fetch on remote builders
Date: Mon, 14 Jan 2019 10:47:38 +0000
Message-ID: <53934.rc247447204@nixpkgs.nixlore.dev>
In-Reply-To: <53934.patch.eac6797380af@nixpkgs.nixlore.dev>
References: <53934@nixpkgs.nixlore.dev> <53934.patch.eac6797380af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53934#discussion_r247447204
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/prefer-remote-fetch/default.nix b/pkgs/build-support/prefer-remote-fetch/default.nix
> @@ -0,0 +1,29 @@
> +# An overlay that download sources on remote builder.
> +# This is useful when the evaluating machine has a slow
> +# upload while the builder can fetch faster directly from the source.
> +# Usage: Put the following snippet in your usual overlay definition:
> +#
> +#   self: super:
> +#     (super.prefer-remote-fetch self super)

If you agree on the design, I am going to add this to the nixpkgs manual too.
