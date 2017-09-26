From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] several MINC additions/updates in separate commits: libminc, minc-tools, minc-widgets, N3, inormalize, EBTKS, mni_autoreg, and some Perl modules
Date: Tue, 26 Sep 2017 06:17:39 +0000
Message-ID: <29782.rc140965413@nixpkgs.nixlore.dev>
In-Reply-To: <29782.patch.4cf407f32866@nixpkgs.nixlore.dev>
References: <29782@nixpkgs.nixlore.dev> <29782.patch.4cf407f32866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29782#discussion_r140965413
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/biology/EBTKS/default.nix b/pkgs/development/libraries/science/biology/EBTKS/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  checkPhase = "ctest --output-on-failure";  # but there are no tests ...
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/BIC-MNI/${pname}";
> +    description = "Library for working with MINC files";
> +    maintainers = with maintainers; [ bcdarwin ];
> +    platforms = platforms.unix;
> +  };

`license = licenses.free;`
