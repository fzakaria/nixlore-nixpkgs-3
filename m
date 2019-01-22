From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-good: Add missing xfixes/xdamage dependencies
Date: Tue, 22 Jan 2019 12:37:42 +0000
Message-ID: <54463.rc249761918@nixpkgs.nixlore.dev>
In-Reply-To: <54463@nixpkgs.nixlore.dev>
References: <54463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54463#discussion_r249761918
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/srt/default.nix b/pkgs/development/libraries/srt/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchFromGitHub, cmake, openssl
> +}:
> +
> +with stdenv.lib;
> +stdenv.mkDerivation rec {
> +  name = "srt-${version}";

I'm new to `nix` and I'm wondering, when is a `pname` attribute necessary? I notice it in some packages, but not in others. Shouldn't it be here?
