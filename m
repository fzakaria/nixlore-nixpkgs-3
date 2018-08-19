From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dozenal: init at version v12010904
Date: Sun, 19 Aug 2018 10:03:57 +0000
Message-ID: <41989.rc211098117@nixpkgs.nixlore.dev>
In-Reply-To: <41989.patch.78e94456fd02@nixpkgs.nixlore.dev>
References: <41989@nixpkgs.nixlore.dev> <41989.patch.78e94456fd02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41989#discussion_r211098117
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dozenal/default.nix b/pkgs/applications/misc/dozenal/default.nix
> @@ -0,0 +1,61 @@
> +{ stdenv, fetchFromGitHub, ncurses, hdate, lua5_2 }:
> +
> +stdenv.mkDerivation rec {
> +  name = "dozenal";
> +  version = "v12010904";

Note that `version` should be a part of `name` and should not contain the `v` prefix.  You can check `builtins.parseDrvName` to see how version strings are parsed out of the derivation name.
