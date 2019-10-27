From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging-next] pythonPackages fixes
Date: Sun, 27 Oct 2019 15:57:18 +0000
Message-ID: <72105.rc339350148@nixpkgs.nixlore.dev>
In-Reply-To: <72105.rc339349880@nixpkgs.nixlore.dev>
References: <72105@nixpkgs.nixlore.dev> <72105.rc339349880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72105#discussion_r339350148
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datadog/default.nix b/pkgs/development/python-modules/datadog/default.nix
> @@ -17,9 +15,12 @@ buildPythonPackage rec {
> [...]
>  
> -  propagatedBuildInputs = [ decorator requests simplejson ];
> +  propagatedBuildInputs = [ decorator requests simplejson pillow ];
>  
> -  checkInputs = [ nose mock pillow ];
> +  checkInputs = [ nose mock pytest ];
> +  checkPhase = ''
> +    pytest tests/unit

? I'm calling pytest, not python
