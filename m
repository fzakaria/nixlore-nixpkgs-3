From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.gtimelog: 0.9.1 -> unstable-2020-05-16
Date: Mon, 19 Aug 2019 19:43:28 +0000
Message-ID: <66332.rc315379491@nixpkgs.nixlore.dev>
In-Reply-To: <66332.rc314942908@nixpkgs.nixlore.dev>
References: <66332@nixpkgs.nixlore.dev> <66332.rc314942908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66332#discussion_r315379491
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gtimelog/default.nix b/pkgs/development/python-modules/gtimelog/default.nix
> @@ -1,43 +1,58 @@
> [...]
> -  propagatedBuildInputs = [ pkgs.gobject-introspection pygobject3 pkgs.makeWrapper pkgs.gtk3 ];
> +  propagatedBuildInputs = [
> +    pygobject3 freezegun mock
> +  ];
>  
>    checkPhase = ''
> -    substituteInPlace runtests --replace "/usr/bin/env python" "${python}/bin/${python.executable}"
> +    substituteInPlace runtests --replace "/usr/bin/env python3" "${python}/bin/python"

Thanks for your feedback. I have updated the PR.
