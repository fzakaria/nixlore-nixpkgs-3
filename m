From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Flake support
Date: Thu, 17 Oct 2019 18:22:26 +0000
Message-ID: <68897.rc336158169@nixpkgs.nixlore.dev>
In-Reply-To: <68897.rc328848390@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev> <68897.rc328848390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897#discussion_r336158169
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -0,0 +1,50 @@
> [...]
> +      packages = {
> +        inherit (pkgs) hello nix fuse nlohmann_json boost firefox;
> +      };
> +
> +      legacyPackages = pkgs;
> +
> +      nixosModules = {
> +        notDetected = ./nixos/modules/installer/scan/not-detected.nix;

> Note: NIX_PATH is unavailable in flake-based builds.

---

Should we add other modules as well? For example, I use the following imports on my server:

    <nixpkgs/nixos/modules/profiles/minimal.nix>
    <nixpkgs/nixos/modules/virtualisation/container-config.nix>
    <nixpkgs/nixos/modules/installer/cd-dvd/channel.nix>
