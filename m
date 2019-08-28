From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotestsum: Init at 0.3.5
Date: Wed, 28 Aug 2019 17:22:59 +0000
Message-ID: <67618.rc318700893@nixpkgs.nixlore.dev>
In-Reply-To: <67618.patch.1c9253ce2b51@nixpkgs.nixlore.dev>
References: <67618@nixpkgs.nixlore.dev> <67618.patch.1c9253ce2b51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67618#discussion_r318700893
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gotestsum/default.nix b/pkgs/development/tools/gotestsum/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchFromGitHub, buildGoModule }:
> +
> +buildGoModule rec {
> +  name = "gotestsum-${version}";

can't remember if buildGoModules supports this, but it is preferred when supported
```suggestion
  pname = "gotestsum";
```
