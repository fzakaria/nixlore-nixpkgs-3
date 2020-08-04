From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsidplayfp: 1.8.7 -> 2.0.4, sidplayfp: 1.4.4 -> 2.0.2, fix API options
Date: Tue, 04 Aug 2020 00:26:05 +0000
Message-ID: <82674.rc464730413@nixpkgs.nixlore.dev>
In-Reply-To: <82674.patch.ef8ecea33d89@nixpkgs.nixlore.dev>
References: <82674@nixpkgs.nixlore.dev> <82674.patch.ef8ecea33d89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82674#discussion_r464730413
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sidplayfp/default.nix b/pkgs/applications/audio/sidplayfp/default.nix
> @@ -1,20 +1,32 @@
> [...]
> +, pulseSupport ? stdenv.isLinux, libpulseaudio
> +}:
>  
> -stdenv.mkDerivation rec {
> -  version = "1.4.4";
> +let
> +
> +  opt = lib.optional;

i would like to keep this as consistent as possible with other derivations
```suggestion
  optional = lib.optional;
```
