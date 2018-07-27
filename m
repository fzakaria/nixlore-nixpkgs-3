From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] httperf: init at 0.9.1
Date: Fri, 27 Jul 2018 00:56:42 +0000
Message-ID: <44095.rc205642838@nixpkgs.nixlore.dev>
In-Reply-To: <44095.patch.115a5ad88bf2@nixpkgs.nixlore.dev>
References: <44095@nixpkgs.nixlore.dev> <44095.patch.115a5ad88bf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44095#discussion_r205642838
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/httperf/default.nix b/pkgs/tools/networking/httperf/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchFromGitHub, autoreconfHook, openssl }:
> +
> +stdenv.mkDerivation rec {
> +  baseName = "httperf";

`baseName` is not a required attribute of mkDerivation. If you want to use this, I think `pname` is a more common attribute name for this idea.
