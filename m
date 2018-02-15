From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcpc: init at version 20070122
Date: Thu, 15 Feb 2018 15:19:56 +0000
Message-ID: <34965.rc168506993@nixpkgs.nixlore.dev>
In-Reply-To: <34965@nixpkgs.nixlore.dev>
References: <34965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34965#discussion_r168506993
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/caprice32/default.nix b/pkgs/misc/emulators/caprice32/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ColinPitrat";
> +    repo  = "caprice32";
> +    rev = "53de69543300f81af85df32cbd21bb5c68cab61e";
> +    sha256 = "12yv56blm49qmshpk4mgc802bs51wv2ra87hmcbf2wxma39c45fy";
> +  };
> +
> +  patchPhase = "substituteInPlace cap32.cfg --replace /usr/local $out";

Suggest using prePatch or postPatch instead. Replacing patchPhase prevents addition of patches while overriding like `caprice32.overrideAttrs (o: {patches = [./foo.patch];})`
