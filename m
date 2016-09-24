From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add libnabo and libpointmatcher
Date: Sat, 24 Sep 2016 12:53:17 +0000
Message-ID: <18837.rc80360303@nixpkgs.nixlore.dev>
In-Reply-To: <18837.patch.0f06454a94ec@nixpkgs.nixlore.dev>
References: <18837@nixpkgs.nixlore.dev> <18837.patch.0f06454a94ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18837#discussion_r80360303
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpointmatcher/default.nix b/pkgs/development/libraries/libpointmatcher/default.nix
> @@ -0,0 +1,41 @@
> +{stdenv, fetchFromGitHub, cmake, eigen, boost, libnabo}:
> +
> +let inherit (stdenv.lib) getVersion versionAtLeast; in
> +
> +assert versionAtLeast (getVersion eigen) "3";

This is quite unusual, we typically just pass the correct version instead of inspecting the version string of dependencies. Please remove this, unless there's a strong reason to do it.
