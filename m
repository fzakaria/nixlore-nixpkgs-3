From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.xlib: 0.17 -> 0.25, enable tests
Date: Thu, 14 Mar 2019 16:31:01 +0000
Message-ID: <57621.c472950306@nixpkgs.nixlore.dev>
In-Reply-To: <57621@nixpkgs.nixlore.dev>
References: <57621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57621#issuecomment-472950306
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for feedback and explanation! Updated accordingly! :)

On Thu, 14 Mar 2019 03:18:37 -0700, Robert Schütz <notifications@github.com> wrote:
> dotlambda requested changes on this pull request.
>
>
>
> >    };
>
> -  # Tests require `pyutil' so disable them to avoid circular references.
> -  doCheck = false;
> +  doCheck = true;
>
> That's set automatically.
> ```suggestion
> ```
>
> >
> -  propagatedBuildInputs = [ six setuptools_scm pkgs.xorg.libX11 ];
> +  checkPhase = ''
> +    python runtests.py
>
> ```suggestion
>     ${python.interpreter} runtests.py
> ```
> That's needed because e.g. PyPy has a different executable name.
>
> >
> -  propagatedBuildInputs = [ six setuptools_scm pkgs.xorg.libX11 ];
> +  checkPhase = ''
> +    python runtests.py
> +  '';
> +
> +  checkInputs = [ mock nose utillinux /* mcookie */ xorg.xauth xorg.xorgserver /* xvfb */ ];
> +  buildInputs = [ setuptools_scm ];
>
> I guess that should be `nativeBuildInputs`.
>
> >
> -  propagatedBuildInputs = [ six setuptools_scm pkgs.xorg.libX11 ];
> +  checkPhase = ''
> +    python runtests.py
> +  '';
> +
> +  checkInputs = [ mock nose utillinux /* mcookie */ xorg.xauth xorg.xorgserver /* xvfb */ ];
> +  buildInputs = [ setuptools_scm ];
> +  propagatedBuildInputs = [ six xorg.libX11 ];
>
> `libX11` probably belongs in `buildInputs`
>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/57621#pullrequestreview-214419371Non-text part: text/html
