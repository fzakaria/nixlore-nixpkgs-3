From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitscope: init at 2017-12-28
Date: Thu, 28 Dec 2017 22:16:02 +0000
Message-ID: <33148.rc159005399@nixpkgs.nixlore.dev>
In-Reply-To: <33148.patch.14018b384e96@nixpkgs.nixlore.dev>
References: <33148@nixpkgs.nixlore.dev> <33148.patch.14018b384e96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33148#discussion_r159005399
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/bitscope/packages.nix b/pkgs/applications/science/electronics/bitscope/packages.nix
> @@ -0,0 +1,216 @@
> [...]
> +  in buildFHSUserEnv {
> +    name = attrs.toolName;
> +    meta = pkg.meta;
> +    runScript = "${pkg.outPath}/bin/${attrs.toolName}";
> +  };
> +in {
> +  dso = let
> +    name = "${toolName}_${version}";

Tip: If package name and version is separated with a dash, Nix will know how to parse it. This currently uses underscore, so Nix will not know the version.
