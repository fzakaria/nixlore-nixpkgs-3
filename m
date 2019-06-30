From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sslsplit: init at 0.5.5
Date: Sun, 30 Jun 2019 10:53:25 +0000
Message-ID: <63922.rc298828115@nixpkgs.nixlore.dev>
In-Reply-To: <63922.patch.e7d12a474c84@nixpkgs.nixlore.dev>
References: <63922@nixpkgs.nixlore.dev> <63922.patch.e7d12a474c84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63922#discussion_r298828115
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/sslsplit/default.nix b/pkgs/tools/networking/sslsplit/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, fetchFromGitHub, openssl, libevent, libpcap, libnet, zlib }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "sslsplit";
> +  name = "${pname}-${version}";

`name` is already defined to be exactly this so if you set `pname` you don't need to set `name`.
