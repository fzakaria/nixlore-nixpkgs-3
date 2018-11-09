From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattercontrol: init at 1.7.5
Date: Fri, 09 Nov 2018 10:03:53 +0000
Message-ID: <49501.rc232199902@nixpkgs.nixlore.dev>
In-Reply-To: <49501.patch.4cd31091c7ba@nixpkgs.nixlore.dev>
References: <49501@nixpkgs.nixlore.dev> <49501.patch.4cd31091c7ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49501#discussion_r232199902
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mattercontrol/default.nix b/pkgs/applications/misc/mattercontrol/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchurl, mono, dpkg, makeWrapper, sqlite }:
> +
> +stdenv.mkDerivation rec {
> +  name = "MatterControl-${version}";
> +  version = "1.7.5";
> +  src = fetchurl {
> +    url = "https://mattercontrol.appspot.com/downloads/mattercontrol-linux/release";

That is not a stable URL so your expected SHA hash won't match once a new version is released upstream.
