From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] click: init at 0.3.1
Date: Sun, 01 Apr 2018 07:28:18 +0000
Message-ID: <38225.rc178450352@nixpkgs.nixlore.dev>
In-Reply-To: <38225.patch.3fda5528b334@nixpkgs.nixlore.dev>
References: <38225@nixpkgs.nixlore.dev> <38225.patch.3fda5528b334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38225#discussion_r178450352
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/click/default.nix b/pkgs/applications/networking/cluster/click/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  cargoSha256 = "03vgbkv9xsnx44vivbbhjgxv9drp0yjnimgy6hwm32x74r00k3hj";
> +
> +  buildInputs = stdenv.lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
> +
> +  meta = with stdenv.lib; {
> +    description = "The \"Command Line Interactive Controller for Kubernetes\"";

(non blocking) you could use `"""` instead of escaping `"`
