From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] spacy: added Explosion AI spaCy, thinc and related tools
Date: Mon, 15 May 2017 06:33:14 +0000
Message-ID: <25791.rc116418204@nixpkgs.nixlore.dev>
In-Reply-To: <25791.r38037045@nixpkgs.nixlore.dev>
References: <25791@nixpkgs.nixlore.dev> <25791.r38037045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25791#discussion_r116418204
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cymem.nix b/pkgs/development/python-modules/cymem.nix
> @@ -0,0 +1,39 @@
> [...]
> +    cd cymem/tests
> +    ${python.interpreter} -m unittest discover -p "*test*"
> +  '';
> +  
> +  meta = with stdenv.lib; {
> +    description = "Cython memory pool for RAII-style memory management";
> +    homepage = https://github.com/explosion/cymem;
> +    platforms = platforms.unix;

don't set platforms in Python packages. The function already takes care of that.
