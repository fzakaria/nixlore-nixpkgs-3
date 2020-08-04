From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsidplayfp: 1.8.7 -> 2.0.4, sidplayfp: 1.4.4 -> 2.0.2, fix API options
Date: Tue, 04 Aug 2020 20:01:39 +0000
Message-ID: <82674.rc465297652@nixpkgs.nixlore.dev>
In-Reply-To: <82674.rc464730918@nixpkgs.nixlore.dev>
References: <82674@nixpkgs.nixlore.dev> <82674.rc464730918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82674#discussion_r465297652
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sidplayfp/default.nix b/pkgs/applications/audio/sidplayfp/default.nix
> @@ -1,20 +1,32 @@
> -{ stdenv, fetchurl, pkgconfig, libsidplayfp }:
> +{ stdenv, lib, fetchurl
> +, pkgconfig
> +, libsidplayfp
> +, alsaSupport ? stdenv.isLinux, alsaLib
> +, pulseSupport ? stdenv.isLinux, libpulseaudio
> +}:

I usually see this in packages which reference the libraries in question. E.g:
```
 buildInputs = [ (some-lib.override{ enablePython=true; }) ]'
```
but it's not always guarenteed that python will be available.

Either way, I don't see a case where it will fail on linux, but might be useful for a darwin user that an assumption is broken.
