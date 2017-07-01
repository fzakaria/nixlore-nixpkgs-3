From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scyther: init at 1.1.3
Date: Sat, 01 Jul 2017 16:24:26 +0000
Message-ID: <27006.rc125164826@nixpkgs.nixlore.dev>
In-Reply-To: <27006.rc125154440@nixpkgs.nixlore.dev>
References: <27006@nixpkgs.nixlore.dev> <27006.rc125154440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27006#discussion_r125164826
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/programming/scyther/default.nix b/pkgs/applications/science/programming/scyther/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, callPackage, callPackage_i686, buildEnv
> +, includeGUI ? true

Thinking about it again, it might be better to default to false, the current NixOS target audience would probably prefer CLI tools (me included). Also the CLI tool doesn't have the mentioned runtime problems with certain protocol
