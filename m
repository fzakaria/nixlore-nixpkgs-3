From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] librepcb-unstable: init at 2017-12-29
Date: Mon, 08 Jan 2018 22:46:54 +0000
Message-ID: <33630.rc160276804@nixpkgs.nixlore.dev>
In-Reply-To: <33630.patch.900e9713c42a@nixpkgs.nixlore.dev>
References: <33630@nixpkgs.nixlore.dev> <33630.patch.900e9713c42a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33630#discussion_r160276804
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/librepcb/default.nix b/pkgs/applications/science/electronics/librepcb/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchgit, qtbase, qttools, qmake, mesa, openssl, zlib }:
> +
> +stdenv.mkDerivation rec {
> +	name = "librepcb-unstable";
> +	version = "2017-12-29";
> +	src = fetchgit {
> +		url = "git://github.com/LibrePCB/LibrePCB";

Using https for cloning is the preferred way. I switched this to `fetchFromGitHub`, which does this.
