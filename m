From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby-zoom: init at 4.1.0
Date: Wed, 26 Oct 2016 10:06:25 +0000
Message-ID: <19799.rc85089369@nixpkgs.nixlore.dev>
In-Reply-To: <19799.patch.219b9d508667@nixpkgs.nixlore.dev>
References: <19799@nixpkgs.nixlore.dev> <19799.patch.219b9d508667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19799#discussion_r85089369
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ruby-zoom/default.nix b/pkgs/tools/text/ruby-zoom/default.nix
> @@ -0,0 +1,18 @@
> +{ lib, bundlerEnv, ruby, stdenv }:
> +
> +bundlerEnv {
> +  name = "ruby-zoom-4.1.0";

If you set `pname = "ruby-zoom";` then the version is automatically derived from the gemset.nix and only the ruby-zoom bins will be exposed to the user.
