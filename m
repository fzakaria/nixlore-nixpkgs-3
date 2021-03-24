From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] StevenBlack-hosts: init at 2.5.52
Date: Wed, 24 Mar 2021 12:55:08 +0000
Message-ID: <80113.rc600449968@nixpkgs.nixlore.dev>
In-Reply-To: <80113.rc599192774@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev> <80113.rc599192774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113#discussion_r600449968
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/StevenBlack-hosts/default.nix b/pkgs/applications/networking/StevenBlack-hosts/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "StevenBlack-hosts";
> +  version = "2.5.52";
> +  src = fetchFromGitHub {
> +    owner = "StevenBlack";
> +    repo = "hosts";
> +    rev = version;
> +    sha256 ="01 rijzfmvwfcirz94h74bx15maqdn9m01g7q197nvzxmr1fk60yd";

I have generated the hash, simply by running `nix-prefetch fetchFromGitHub …`.
I expect the update scripts to update said hash on version update.

It's pratically required for nixpkgs to include the hash of the source, as one of its objectives is to ensure reproducibility of the package builds.
