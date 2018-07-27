From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-shell: init at 0.0.21
Date: Fri, 27 Jul 2018 17:02:59 +0000
Message-ID: <43802.rc205838291@nixpkgs.nixlore.dev>
In-Reply-To: <43802.patch.423972a257a9@nixpkgs.nixlore.dev>
References: <43802@nixpkgs.nixlore.dev> <43802.patch.423972a257a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43802#discussion_r205838291
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kube-shell/default.nix b/pkgs/development/tools/kube-shell/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  buildInputs = with pythonPackages; [ pexpect ];
> +
> +  buildPhase = ''
> +    export HOME=$(mktemp -d)
> +    ${python.interpreter} setup.py build
> +  '';
> +
> +  installPhase = ''

Install phase should also be handled by buildPythonApplication.
