From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Reorganize GNOME tests, re-enable LightDM for release-combined
Date: Wed, 07 Aug 2019 18:59:28 +0000
Message-ID: <66236.rc311713235@nixpkgs.nixlore.dev>
In-Reply-To: <66236.rc311710181@nixpkgs.nixlore.dev>
References: <66236@nixpkgs.nixlore.dev> <66236.rc311710181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66236#discussion_r311713235
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gnome3-xorg.nix b/nixos/tests/gnome3-xorg.nix
> @@ -1,7 +1,7 @@
>  import ./make-test.nix ({ pkgs, ...} : {
>    name = "gnome3-xorg";
>    meta = with pkgs.stdenv.lib.maintainers; {
> -    maintainers = [ domenkozar eelco lethalman ];
> +    maintainers = pkgs.gnome3.maintainers;

Have they contributed to the test in the past year? Would they be responsive to pings to fix and review it?
