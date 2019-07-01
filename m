From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Mon, 01 Jul 2019 18:51:46 +0000
Message-ID: <61253.rc299173537@nixpkgs.nixlore.dev>
In-Reply-To: <61253.rc291200094@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.rc291200094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r299173537
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
> @@ -1,35 +1,83 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    ${python3.interpreter} setup.py install --skip-build --prefix=$out
> +    wrapPythonPrograms
> +  '';
> +
> +  passthru = { inherit wxGTK openglSupport; };

dropping mac support as can't test
