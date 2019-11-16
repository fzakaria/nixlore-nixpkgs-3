From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gmrender-resurrect: cc96ede -> 0.0.8
Date: Sat, 16 Nov 2019 22:09:21 +0000
Message-ID: <71474.rc347109086@nixpkgs.nixlore.dev>
In-Reply-To: <71474.patch.4c17cccf8880@nixpkgs.nixlore.dev>
References: <71474@nixpkgs.nixlore.dev> <71474.patch.4c17cccf8880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71474#discussion_r347109086
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gmrender-resurrect/default.nix b/pkgs/tools/networking/gmrender-resurrect/default.nix
> @@ -1,38 +1,38 @@
> [...]
> -    maintainers = [ maintainers.koral ];
> -  };
> -}
> +{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, makeWrapper, gstreamer
> +, gst-plugins-base, gst-plugins-good, gst-plugins-bad, gst-plugins-ugly, gst-libav, libupnp }:
> +
> +let
> +  version = "v0.0.8";

```suggestion
  version = "0.0.8";
```
Version [must start with a digit](https://nixos.org/nixpkgs/manual/#sec-package-naming) for Nix to parse it correctly
