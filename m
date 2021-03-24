From: "StevenBlack" <StevenBlack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] StevenBlack-hosts: init at 2.5.52
Date: Wed, 24 Mar 2021 05:18:07 +0000
Message-ID: <80113.rc600181293@nixpkgs.nixlore.dev>
In-Reply-To: <80113.rc599192774@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev> <80113.rc599192774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113#discussion_r600181293
X-GitHub-Login: StevenBlack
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

The space character issue aside, this makes me think I should be publishing the hash for each hosts file I generate to ensure the integrity of the chain of custody.

@SuperSandro2000 who generates the hash currently?  It's most unusual to have a hash created downstream from its origin. 

Am I missing context here?

I am happy to generate the hashes in the future...
