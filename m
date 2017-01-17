From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packet: init at 20161215-2b8f07a
Date: Tue, 17 Jan 2017 13:49:03 +0000
Message-ID: <21951.rc96414163@nixpkgs.nixlore.dev>
In-Reply-To: <21951.patch.ad9b6a10c616@nixpkgs.nixlore.dev>
References: <21951@nixpkgs.nixlore.dev> <21951.patch.ad9b6a10c616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21951#discussion_r96414163
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/packet/default.nix b/pkgs/development/tools/packet/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +buildGoPackage rec {
> +  name = "packet-${version}";
> +  version = "20161215-${stdenv.lib.strings.substring 0 7 rev}";
> +  rev = "2b8f07ae2246e1a96e007233419867fa0d6747f9";
> +
> +  goPackagePath = "github.com/ebsarr/packet";
> +
> +  src = fetchgit {

`fetchFromGitHub`
