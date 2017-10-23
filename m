From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipget: init at 0.2.5
Date: Mon, 23 Oct 2017 03:39:19 +0000
Message-ID: <30704.rc146161123@nixpkgs.nixlore.dev>
In-Reply-To: <30704.rc146156959@nixpkgs.nixlore.dev>
References: <30704@nixpkgs.nixlore.dev> <30704.rc146156959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30704#discussion_r146161123
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ipget/default.nix b/pkgs/applications/networking/ipget/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildGoPackage rec {
> +  name = "ipget-${version}";
> +  version = "0.2.5";
> +  rev = "v${version}";
> +
> +  goPackagePath = "github.com/ipfs/ipget";
> +  
> +  extraSrcPaths = [

There is no relation. As I understand, ```fetchgx``` learns about relevant dependencies independently via IPNS and then downloads everything from IPFS. On our side we just put all dependencies in one fixed-hash derivation. I think this is the same way as how rust/cargo in nixpkgs currently work in nixpkgs.
