From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: 2.2.11 -> 2.2.12 (security!)
Date: Wed, 04 Sep 2019 00:25:24 +0000
Message-ID: <68040.rc320529644@nixpkgs.nixlore.dev>
In-Reply-To: <68040.patch.370b3cc34f1f@nixpkgs.nixlore.dev>
References: <68040@nixpkgs.nixlore.dev> <68040.patch.370b3cc34f1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68040#discussion_r320529644
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/default.nix b/pkgs/misc/cups/default.nix
> @@ -12,15 +12,15 @@ stdenv.mkDerivation rec {
>    pname = "cups";
>  
>    # After 2.2.6, CUPS requires headers only available in macOS 10.12+
> -  version = if stdenv.isDarwin then "2.2.6" else "2.2.11";

Shouldn't we start marking cups as insecure on darwin?
