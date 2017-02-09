From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cdo: init at 1.7.2
Date: Thu, 09 Feb 2017 14:56:08 +0000
Message-ID: <22496.rc100323204@nixpkgs.nixlore.dev>
In-Reply-To: <22496.patch.cc916873af4a@nixpkgs.nixlore.dev>
References: <22496@nixpkgs.nixlore.dev> <22496.patch.cc916873af4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22496#discussion_r100323204
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cdo/default.nix b/pkgs/development/libraries/cdo/default.nix
> @@ -0,0 +1,60 @@
> +{ stdenv, fetchurl, curl
> +, enable_data ? true        # DATA support [default=yes]

Note that these parameters are not discoverable. Packages in Nixpkgs are usually configured with lowest-common denominator in mind, using params only sparingly. Reifying every `configure` switch as a parameter is certainly going overboard in any case.

Please consider reducing this to only cover options users are likely to want to change or for features that are particularly costly in terms of build footprint.
