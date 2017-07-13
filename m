From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ring-daemon: init at 2017-07-11
Date: Thu, 13 Jul 2017 16:23:08 +0000
Message-ID: <27311.rc127264304@nixpkgs.nixlore.dev>
In-Reply-To: <27311.patch.484df87ab13f@nixpkgs.nixlore.dev>
References: <27311@nixpkgs.nixlore.dev> <27311.patch.484df87ab13f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27311#discussion_r127264304
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ring-daemon/restbed.nix b/pkgs/applications/networking/instant-messengers/ring-daemon/restbed.nix
> @@ -0,0 +1,41 @@
> [...]
> +, asio
> +, openssl
> +, patches
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "restbed-${version}";
> +  version = "34187502642144ab9f749ab40f5cdbd8cb17a54a";

I guess this is strictly an internal component, but in general using revisions for version strings is not recommended. It is important that `new > old` so that name based package management will be able to pick up on updated versions. You can use the date of the revision in `year-month-day` format instead.
