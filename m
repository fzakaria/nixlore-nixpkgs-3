From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos,nixpkgs: only build essentials on i686
Date: Sun, 06 Aug 2017 07:37:23 +0000
Message-ID: <27923.rc131536231@nixpkgs.nixlore.dev>
In-Reply-To: <27923.patch.641e071be9ef@nixpkgs.nixlore.dev>
References: <27923@nixpkgs.nixlore.dev> <27923.patch.641e071be9ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27923#discussion_r131536231
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -54,43 +57,36 @@ let
>                jobs.manual
>                jobs.lib-tests
>                jobs.stdenv.x86_64-linux
> -              jobs.stdenv.i686-linux

I know I'm late, but I'd personally keep stdenv in there, as we still want to support *some* packages built by it (e.g. wine).
