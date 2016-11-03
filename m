From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add jackline and (updated) ocaml-dependencies
Date: Thu, 03 Nov 2016 12:19:22 +0000
Message-ID: <20090.rc86330554@nixpkgs.nixlore.dev>
In-Reply-To: <20090.rc86325187@nixpkgs.nixlore.dev>
References: <20090@nixpkgs.nixlore.dev> <20090.rc86325187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20090#discussion_r86330554
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jackline/default.nix b/pkgs/applications/networking/instant-messengers/jackline/default.nix
> @@ -0,0 +1,37 @@
> +{stdenv, fetchFromGitHub, ocamlPackages}:
> +
> +assert stdenv.lib.versionAtLeast ocamlPackages.ocaml.version "4.02.2";

I don't use `buildOcaml`, because it is for ocaml modules, there, so that does not work.
