From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] semver-tool: init at 2.1.0
Date: Sun, 25 Nov 2018 12:11:03 +0000
Message-ID: <51004.rc236070972@nixpkgs.nixlore.dev>
In-Reply-To: <51004.patch.240e5c3c1f54@nixpkgs.nixlore.dev>
References: <51004@nixpkgs.nixlore.dev> <51004.patch.240e5c3c1f54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51004#discussion_r236070972
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/semver-tool/default.nix b/pkgs/development/tools/misc/semver-tool/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "fsaintjacques";
> +    repo = "semver-tool";
> +    rev = version;
> +    sha256 = "0lpwsa86qb5w6vbnsn892nb3qpxxx9ifxch8pw3ahzx2dqhdgnrr";
> +  };
> +
> +  installPhase = ''

Please add `runHook preInstall` and `runHook postInstall`. And also report the issue with path hardcoded in the install path.
