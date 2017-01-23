From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] trezord: init at 1.2.0
Date: Mon, 23 Jan 2017 17:58:16 +0000
Message-ID: <22054.rc97377494@nixpkgs.nixlore.dev>
In-Reply-To: <22054.patch.d6abf9a9beba@nixpkgs.nixlore.dev>
References: <22054@nixpkgs.nixlore.dev> <22054.patch.d6abf9a9beba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22054#discussion_r97377494
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/trezord/default.nix b/pkgs/servers/trezord/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +let
> +  version = "1.2.0";
> +in
> +
> +stdenv.mkDerivation rec {
> +  name = "trezord-${version}";
> +
> +  src = fetchgit {

use `fetchFromGitHub` here
