From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcpretty init
Date: Tue, 27 Nov 2018 20:40:24 +0000
Message-ID: <48494.rc236837377@nixpkgs.nixlore.dev>
In-Reply-To: <48494.rc236826621@nixpkgs.nixlore.dev>
References: <48494@nixpkgs.nixlore.dev> <48494.rc236826621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48494#discussion_r236837377
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcpretty/default.nix b/pkgs/development/tools/xcpretty/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, bundlerEnv, ruby }:
> +
> +bundlerEnv rec {

That makes sense.  I changed it to accept a `passthru` argument and to make the `exes` argument optional, defaulting to the `pname`.
