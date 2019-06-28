From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-firmware: enable cross compilation
Date: Fri, 28 Jun 2019 00:22:06 +0000
Message-ID: <63866.rc298415933@nixpkgs.nixlore.dev>
In-Reply-To: <63866.patch.1525a519e54a@nixpkgs.nixlore.dev>
References: <63866@nixpkgs.nixlore.dev> <63866.patch.1525a519e54a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63866#discussion_r298415933
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/alsa-firmware/default.nix b/pkgs/os-specific/linux/alsa-firmware/default.nix
> @@ -1,4 +1,4 @@
> -{stdenv, fetchurl}:
> +{stdenv, buildPackages, autoconf, automake, fetchurl}:

```suggestion
{ stdenv, buildPackages, autoreconfHook, fetchurl }:
```

Spaces + autoreconfHook
