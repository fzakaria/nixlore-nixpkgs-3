From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buku: Enabled tests and added shell completion
Date: Fri, 30 Jun 2017 11:40:01 +0000
Message-ID: <26968.rc125019880@nixpkgs.nixlore.dev>
In-Reply-To: <26968.patch.ab162eeffca4@nixpkgs.nixlore.dev>
References: <26968@nixpkgs.nixlore.dev> <26968.patch.ab162eeffca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26968#discussion_r125019880
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/buku/default.nix b/pkgs/applications/misc/buku/default.nix
> @@ -12,20 +11,41 @@ with pythonPackages; buildPythonApplication rec {
> [...]
> -  phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
> +  preCheck = ''
> +    # Fixes two tests for wrong encoding
> +    export PYTHONIOENCODING=utf-8
> +
> +    # Should be upstream, see https://github.com/jarun/Buku/pull/167
> +    substituteInPlace setup.py \
> +      --replace "hypothesis==3.7.0" "hypothesis>=3.7.0"

Update: This would get fixed with https://github.com/jarun/Buku/pull/167, thanks @rachmadaniHaryono! Can therefore be removed when Buku is bumped next time
