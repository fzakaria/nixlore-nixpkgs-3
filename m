From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mininet: init at 2.3.0d4
Date: Fri, 16 Nov 2018 10:00:45 +0000
Message-ID: <41261.rc234148894@nixpkgs.nixlore.dev>
In-Reply-To: <41261.rc234125488@nixpkgs.nixlore.dev>
References: <41261@nixpkgs.nixlore.dev> <41261.rc234125488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41261#discussion_r234148894
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/mininet/default.nix b/pkgs/tools/virtualization/mininet/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    mkdir -p $out $py
> +    # without --root, install fails
> +    ${pyEnv.interpreter} setup.py install --root="/" --prefix=$py
> +  '';
> +
> +  doCheck = false;
> +
> +  buildInputs = [ python.pkgs.wrapPython which help2man pyEnv ];

the makefile overrides PYTHONPATH which generates an error. In principle it should be needed only during install. I will try to send a patch upstream.
