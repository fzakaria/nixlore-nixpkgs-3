From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Twitch-Chat-Downloader: init with dependencies
Date: Thu, 21 Nov 2019 05:02:19 +0000
Message-ID: <71166.rc348897000@nixpkgs.nixlore.dev>
In-Reply-To: <71166.rc348628560@nixpkgs.nixlore.dev>
References: <71166@nixpkgs.nixlore.dev> <71166.rc348628560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71166#discussion_r348897000
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rx/3.0.nix b/pkgs/development/python-modules/rx/3.0.nix
> @@ -0,0 +1,31 @@
> [...]
> +, lib
> +, pytest
> +, pytest-asyncio
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "Rx";
> +  version = "3.0.1";

It looks like nothing uses Rx version 1.6 currently. I'll upgrade it in-place instead of adding a new version.
