From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: 1.0.2 -> 1.1.3 & moved dependencies to python-modules
Date: Wed, 01 Aug 2018 09:09:12 +0000
Message-ID: <44276.rc206806415@nixpkgs.nixlore.dev>
In-Reply-To: <44276.patch.f4e759b066d1@nixpkgs.nixlore.dev>
References: <44276@nixpkgs.nixlore.dev> <44276.patch.f4e759b066d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44276#discussion_r206806415
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graphitepager/default.nix b/pkgs/development/python-modules/graphitepager/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    jinja2 markupsafe pagerduty pushbullet python_magic python-simple-hipchat
> +    pyyaml redis requests six websocket_client
> +  ];
> +
> +  patchPhase = "> requirements.txt";

Here as well. Would be best to get rid of it.
