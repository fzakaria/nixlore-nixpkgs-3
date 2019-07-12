From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpcui: init at 0.2.0
Date: Fri, 12 Jul 2019 01:31:25 +0000
Message-ID: <64644.rc302798898@nixpkgs.nixlore.dev>
In-Reply-To: <64644.patch.d4858a01e16e@nixpkgs.nixlore.dev>
References: <64644@nixpkgs.nixlore.dev> <64644.patch.d4858a01e16e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64644#discussion_r302798898
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/grpcui/default.nix b/pkgs/tools/networking/grpcui/default.nix
> @@ -0,0 +1,23 @@
> +{ buildGoModule, fetchFromGitHub, lib }:
> +
> +buildGoModule rec {
> +  version = "0.2.0";
> +  name = "grpcui-${version}";

Please use `pname = "grpcui";` instead of `name`. `name` is automatically implied if you set `pname` and `version`.
