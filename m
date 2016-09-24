From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add libnabo and libpointmatcher
Date: Sat, 24 Sep 2016 12:51:44 +0000
Message-ID: <18837.rc80360287@nixpkgs.nixlore.dev>
In-Reply-To: <18837.patch.0f06454a94ec@nixpkgs.nixlore.dev>
References: <18837@nixpkgs.nixlore.dev> <18837.patch.0f06454a94ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18837#discussion_r80360287
X-GitHub-Login: joachifm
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

I just realized that this is the prefix of the revision and not an actual version. The new guidelines state that packages derived from vcs checkouts shall use the date of the commit in year-month-day format as the version. This is to ensure that version strings satisfy `new > old`.
