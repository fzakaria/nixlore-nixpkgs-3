From: "assembledev" <assembledev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde-thumbnailer-apk: init at 2.0
Date: Tue, 22 Dec 2026 20:59:34 +0000
Message-ID: <603413.rc5023839712@nixpkgs.nixlore.dev>
In-Reply-To: <603413.patch.8b0e720780e4@nixpkgs.nixlore.dev>
References: <603413@nixpkgs.nixlore.dev> <603413.patch.8b0e720780e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603413#discussion_r5023839712
X-GitHub-Login: assembledev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222205934.LV0yKo5PNiL6JH--mSr3s0AocUqGlYzJbAV5cIY62e8@z>

> diff --git a/pkgs/by-name/kd/kde-thumbnailer-apk/package.nix b/pkgs/by-name/kd/kde-thumbnailer-apk/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  fetchFromGitHub,
> +  kdePackages,
> +  libzip,
> +  shared-mime-info,
> +  cmake,
> +}:
> +stdenv.mkDerivation rec {
> +  name = "kde-thumbnailer-apk";

Should be `pname` to include version in the derivation name.
