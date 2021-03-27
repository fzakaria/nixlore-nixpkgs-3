From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] StevenBlack-hosts: init at 2.5.52
Date: Sat, 27 Mar 2021 00:57:16 +0000
Message-ID: <80113.rc602646148@nixpkgs.nixlore.dev>
In-Reply-To: <80113.rc599192774@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev> <80113.rc599192774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113#discussion_r602646148
X-GitHub-Login: SuperSandro2000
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

> The space character issue aside, this makes me think I should be publishing the hash for each hosts file I generate to ensure the integrity of the chain of custody.

We do not verify such hashes normally and because of some normalization done fetchFromGitHub will most likely return different hashes anyway.

> who generates the hash currently? It's most unusual to have a hash created downstream from its origin.

That is totally normal for nix and hashes are verified by the CI and everyone who tries to build the packages locally because the hashes are not already in the binary cache.

> Another observation. The latest release of hosts is 3.5.2. Release 2.5.52, referenced here, is from Feb 9, 2020. More than a year ago. We release between 1 and 3 times per week, depending on what comes in.

The review process took some time so we will probably need to update it right after merging.
