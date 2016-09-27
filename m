From: "cryptix" <cryptix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add libnabo and libpointmatcher
Date: Tue, 27 Sep 2016 13:58:04 +0000
Message-ID: <18837.rc80698165@nixpkgs.nixlore.dev>
In-Reply-To: <18837.rc80360287@nixpkgs.nixlore.dev>
References: <18837@nixpkgs.nixlore.dev> <18837.rc80360287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18837#discussion_r80698165
X-GitHub-Login: cryptix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpointmatcher/default.nix b/pkgs/development/libraries/libpointmatcher/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +let inherit (stdenv.lib) getVersion versionAtLeast; in
> +
> +assert versionAtLeast (getVersion eigen) "3";
> +assert versionAtLeast (getVersion boost) "1.48";
> +assert versionAtLeast (getVersion eigen) "1.0.6";
> +
> +stdenv.mkDerivation rec {
> +  version = "7504481";

Ah, okay. I wondered about this as well.
