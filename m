From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Mon, 07 Nov 2022 23:19:25 +0000
Message-ID: <61253.rc1015991969@nixpkgs.nixlore.dev>
In-Reply-To: <61253.patch.2672fb315ff1@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.patch.2672fb315ff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r1015991969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/deeplabcut/default.nix b/pkgs/applications/science/machine-learning/deeplabcut/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +in
> +py.toPythonApplication
> +  (py.deeplabcut.overridePythonAttrs(old: rec {
> +  pname = "deeplabcut-gui";
> +
> +  script = writeText "deeplabcut"
> +    ''
> +      #!/usr/bin/env python

Please substitute this right away.
