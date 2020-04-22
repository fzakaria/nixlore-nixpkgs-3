From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowbar: init at unstable-2020-04-23
Date: Wed, 22 Apr 2020 21:01:10 +0000
Message-ID: <85797.rc413329816@nixpkgs.nixlore.dev>
In-Reply-To: <85797.patch.2d39da6ab5b0@nixpkgs.nixlore.dev>
References: <85797@nixpkgs.nixlore.dev> <85797.patch.2d39da6ab5b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85797#discussion_r413329816
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/crowbar/default.nix b/pkgs/tools/security/crowbar/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ freerdp nmap openvpn python3Packages.paramiko ];
> +
> +  patchPhase = ''
> +    cp ${./setup.py} setup.py
> +    sed -i 's,/usr/bin/nmap,${nmap}/bin/nmap,' lib/nmap.py
> +  '';

this should be upstreamed, especially as a tool.

Then expose `entry_points` in the setup.py so that pip will create an executable as part of package installation. It will remove the need for your installPhase as well.
