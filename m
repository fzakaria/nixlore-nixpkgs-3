From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: v243.3 -> v243.4
Date: Tue, 26 Nov 2019 08:00:44 +0000
Message-ID: <74207.rc350585865@nixpkgs.nixlore.dev>
In-Reply-To: <74207.rc350451843@nixpkgs.nixlore.dev>
References: <74207@nixpkgs.nixlore.dev> <74207.rc350451843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74207#discussion_r350585865
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -36,10 +36,10 @@ in stdenv.mkDerivation {
>    # When updating, use https://github.com/systemd/systemd-stable tree, not the development one!
>    # Also fresh patches should be cherry-picked from that tree to our current one.
>    src = fetchFromGitHub {
> -    owner = "NixOS";
> +    owner = "flokli";

The commit should be reachable through the NixOS repo as well as long as it exists somewhere in the fork network, so this shouldn't even be necessary. (Here this feature is convenient, but it can also be bad, see e.g. https://github.com/nixos/nixpkgs/commit/7b4c9e9d012)
