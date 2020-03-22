From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: dracut: init at 049
Date: Sun, 22 Mar 2020 13:44:03 +0000
Message-ID: <77868.rc396095294@nixpkgs.nixlore.dev>
In-Reply-To: <77868.rc368249387@nixpkgs.nixlore.dev>
References: <77868@nixpkgs.nixlore.dev> <77868.rc368249387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77868#discussion_r396095294
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dracut/default.nix b/pkgs/os-specific/linux/dracut/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +, zstd
> +, xz
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "dracut";
> +  version = "049";
> +  src = fetchurl {

@ajs124 is right @CMCDragonkai - We prefer `fetchFromGitHub` since it's easier to parse our package set that way and it's easier to override the revision (`rev`) with the `\\` operator. Plus, it might be useful in the future when automatic updaters scripts will see that instead of the too generic `fetchurl`.
