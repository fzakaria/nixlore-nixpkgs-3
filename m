From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmt: init at 5.2.1
Date: Mon, 15 Oct 2018 23:14:09 +0000
Message-ID: <48428.rc225346217@nixpkgs.nixlore.dev>
In-Reply-To: <48428.rc225345970@nixpkgs.nixlore.dev>
References: <48428@nixpkgs.nixlore.dev> <48428.rc225345970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48428#discussion_r225346217
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchFromGitHub, cmake, shared ? false }:

I would also rename it to `enableShared` otherwise it can easily collide, when somebody adds a package called `shared`.
