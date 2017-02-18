From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdr: init at 4.2.0
Date: Sat, 18 Feb 2017 00:00:43 +0000
Message-ID: <22770.rc101871847@nixpkgs.nixlore.dev>
In-Reply-To: <22770.patch.cbe765043f2c@nixpkgs.nixlore.dev>
References: <22770@nixpkgs.nixlore.dev> <22770.patch.cbe765043f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22770#discussion_r101871847
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/programming/fdr/default.nix b/pkgs/applications/science/programming/fdr/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +        "$out/lib/$l"
> +    done
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://www.cs.ox.ac.uk/projects/fdr/;
> +    description = "The CSP refinement checker";
> +    license = stdenv.lib.licenses.unfreeRedistributable;

nitpick alert - due to ```meta = with stdenv.lib;``` you can do ```license = licenses.unfreeRedistributable;```.
