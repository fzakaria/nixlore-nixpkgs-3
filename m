From: "cryptix" <cryptix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add libnabo and libpointmatcher
Date: Thu, 22 Sep 2016 15:52:07 +0000
Message-ID: <18837.rc80073528@nixpkgs.nixlore.dev>
In-Reply-To: <18837.rc80024932@nixpkgs.nixlore.dev>
References: <18837@nixpkgs.nixlore.dev> <18837.rc80024932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18837#discussion_r80073528
X-GitHub-Login: cryptix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpointmatcher/default.nix b/pkgs/development/libraries/libpointmatcher/default.nix
> @@ -0,0 +1,38 @@
> +{stdenv, fetchgit, cmake, eigen, boost, libnabo}:
> +
> +let inherit (stdenv.lib) getVersion versionAtLeast; in
> +
> +assert versionAtLeast (getVersion eigen) "3";
> +assert versionAtLeast (getVersion boost) "1,48";

Whoops. good spotting, thanks! It's a typo.
