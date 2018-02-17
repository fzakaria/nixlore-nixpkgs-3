From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmon: init at 16g
Date: Sat, 17 Feb 2018 10:55:28 +0000
Message-ID: <33285.rc168918886@nixpkgs.nixlore.dev>
In-Reply-To: <33285.patch.375a9e75e5bb@nixpkgs.nixlore.dev>
References: <33285@nixpkgs.nixlore.dev> <33285.patch.375a9e75e5bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33285#discussion_r168918886
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nmon/builder.sh b/pkgs/os-specific/linux/nmon/builder.sh
> @@ -0,0 +1,11 @@
> +source $stdenv/setup

Nit: this is an old-school way of packaging; it's way more common to inline the builder in the Nix expression/rely on the standard build sequence. In this case, I think you can get away with setting `buildPhase` and `installPhase` (setting `buildCommand` could work too, but then you need more boilerplate).
