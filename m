From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredwg: init at 0.10.1
Date: Sun, 27 Oct 2019 18:52:20 +0000
Message-ID: <71864.rc339357785@nixpkgs.nixlore.dev>
In-Reply-To: <71864.rc339357651@nixpkgs.nixlore.dev>
References: <71864@nixpkgs.nixlore.dev> <71864.rc339357651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71864#discussion_r339357785
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libredwg/default.nix b/pkgs/development/libraries/libredwg/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, stdenv, fetchFromGitHub, autoreconfHook, texinfo, pcre2
> +, enablePython ? false, python, swig, ncurses
> +}:
> +let
> +  isPython3 = enablePython && lib.versionAtLeast python.version "3";

another option, you can choose either one
