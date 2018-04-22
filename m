From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spdk: init at 18.04-pre
Date: Sun, 22 Apr 2018 01:33:44 +0000
Message-ID: <39138.rc183223292@nixpkgs.nixlore.dev>
In-Reply-To: <39138.patch.7d44b6525cc9@nixpkgs.nixlore.dev>
References: <39138@nixpkgs.nixlore.dev> <39138.patch.7d44b6525cc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39138#discussion_r183223292
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/spdk/default.nix b/pkgs/misc/drivers/spdk/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, gcc
> +, openssl
> +, python
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "spdk-${version}";
> +  version = "v18.04-pre";

Any reason for this? If possible I think we'd prefer v18.01 (and use the corresponding tag).
