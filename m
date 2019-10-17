From: "magenbluten" <magenbluten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suricata: 4.1.5 -> 5.0.0
Date: Thu, 17 Oct 2019 15:24:57 +0000
Message-ID: <71281.rc336073114@nixpkgs.nixlore.dev>
In-Reply-To: <71281.patch.cdd0f3d704db@nixpkgs.nixlore.dev>
References: <71281@nixpkgs.nixlore.dev> <71281.patch.cdd0f3d704db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71281#discussion_r336073114
X-GitHub-Login: magenbluten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ids/suricata/default.nix b/pkgs/applications/networking/ids/suricata/default.nix
> @@ -1,13 +1,18 @@
> [...]
>  , lib
>  , fetchurl
> +, clang
> +, llvm
>  , pkgconfig
>  , makeWrapper
>  , file
>  , geoip

if `geoip` isn't needed anymore remove it from the imports (`libmaxminddb` is used instead?)
