From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarf-fortress: TWBT & Lazy Pack
Date: Fri, 06 Jul 2018 02:08:08 +0000
Message-ID: <43081.rc200533581@nixpkgs.nixlore.dev>
In-Reply-To: <43081.rc200467108@nixpkgs.nixlore.dev>
References: <43081@nixpkgs.nixlore.dev> <43081.rc200467108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43081#discussion_r200533581
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/twbt/default.nix b/pkgs/games/dwarf-fortress/twbt/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenvNoCC, fetchurl, unzip }:

It would make it more portable. For instance "twbt.plug.so" is compiled for x86_64-linux. Someone might want to compile a version for i686-linux as well - or something besides linux. We also frequently hit issues where the linked libc.so or libgcc.so are not the same version on the system so it hits an issue (especially on NixOS where things are not always in the right place).
