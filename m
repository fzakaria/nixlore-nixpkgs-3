From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.robotframework-debuglibrary: init at 1.2
Date: Fri, 14 Feb 2020 19:18:56 +0000
Message-ID: <80134.rc379601459@nixpkgs.nixlore.dev>
In-Reply-To: <80134.patch.5ed5bb75ac4b@nixpkgs.nixlore.dev>
References: <80134@nixpkgs.nixlore.dev> <80134.patch.5ed5bb75ac4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80134#discussion_r379601459
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework-debuglibrary/default.nix b/pkgs/development/python-modules/robotframework-debuglibrary/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  prompt-toolkit-version-1 = prompt_toolkit.overrideAttrs (oldAttrs: rec {
> +    version = "1.0.18";
> +    src = fetchPypi {
> +      inherit version;
> +      pname = oldAttrs.pname;
> +      sha256 = "dd4fca02c8069497ad931a2d09914c6b0d1b50151ce876bc15bde4c747090126";
> +    };
> +  });

overriding versions in `python-modules` isn't allowed, as it can create incoherent package sets
