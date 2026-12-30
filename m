From: "alejandro-angulo" <alejandro-angulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.python-roborock: 7.26.1 -> 7.41.0
Date: Wed, 30 Dec 2026 03:35:58 +0000
Message-ID: <608326.rc5093976221@nixpkgs.nixlore.dev>
In-Reply-To: <608326.rc5080283065@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev> <608326.rc5080283065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326#discussion_r5093976221
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230033558.y7F6YC5cRtcU1YJZEuyRDesxNWffVnzyHF-Yws3w66U@z>

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -215,6 +215,12 @@ python3Packages.buildPythonApplication rec {
> [...]
>      # Upstream PR: https://github.com/home-assistant/core/pull/198171
>      ./patches/pyotp-2.12.patch
> +
> +    # python-roborock 7.41.0 added new state/error/mode codes that the status
> +    # sensor exposes as enum options. HA 2026.12.3 pins python-roborock==7.26.1,
> +    # so this is a downstream compatibility patch. Remove once HA pins
> +    # python-roborock >= 7.41.0.
> +    ./patches/roborock-python-7.41-snapshot.patch

good call @dotlambda and thanks for opening that pr upstream @Allsimon
