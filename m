From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] several MINC additions/updates in separate commits: libminc, minc-tools, minc-widgets, N3, inormalize, EBTKS, mni_autoreg, and some Perl modules
Date: Tue, 26 Sep 2017 05:46:18 +0000
Message-ID: <29782.rc140961937@nixpkgs.nixlore.dev>
In-Reply-To: <29782.patch.82a0996beeb9@nixpkgs.nixlore.dev>
References: <29782@nixpkgs.nixlore.dev> <29782.patch.82a0996beeb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29782#discussion_r140961937
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/minc-tools/default.nix b/pkgs/applications/science/biology/minc-tools/default.nix
> @@ -1,21 +1,29 @@
> [...]
> +
> +  postFixup = ''
> +    for prog in minccomplete minchistory mincpik; do
> +      wrapProgram $out/bin/$prog --prefix PERL5LIB : $PERL5LIB
> +    done
> +  '';
>  
>    meta = with stdenv.lib; {

Could you also add a `license = licenses.free;` field for meta in this update too?
