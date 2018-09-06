From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bjoern: init at 2.2.2
Date: Thu, 06 Sep 2018 16:11:09 +0000
Message-ID: <45557.rc215686958@nixpkgs.nixlore.dev>
In-Reply-To: <45557.patch.5d5f4c5a0ba8@nixpkgs.nixlore.dev>
References: <45557@nixpkgs.nixlore.dev> <45557.patch.5d5f4c5a0ba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45557#discussion_r215686958
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bjoern/default.nix b/pkgs/development/python-modules/bjoern/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1w5z9agacci4shmkg9gh46ifj2a724rrgbykdv14830f7jq3dcmi";
> +  };
> +
> +  buildInputs = [ libev ];
> +
> +  checkPhase = ''
> +    python tests/keep-alive-behaviour.py 2>/dev/null

${python.interpreter}
