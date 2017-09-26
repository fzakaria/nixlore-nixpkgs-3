From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] several MINC additions/updates in separate commits: libminc, minc-tools, minc-widgets, N3, inormalize, EBTKS, mni_autoreg, and some Perl modules
Date: Tue, 26 Sep 2017 06:16:13 +0000
Message-ID: <29782.rc140965242@nixpkgs.nixlore.dev>
In-Reply-To: <29782.patch.82a0996beeb9@nixpkgs.nixlore.dev>
References: <29782@nixpkgs.nixlore.dev> <29782.patch.82a0996beeb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29782#discussion_r140965242
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libminc/default.nix b/pkgs/development/libraries/libminc/default.nix
> @@ -1,21 +1,30 @@
> [...]
> +
> +  checkPhase = ''
> +    export LD_LIBRARY_PATH="$(pwd)"  # see #22060
> +    ctest -E ezminc_rw_test --output-on-failure   # ezminc_rw_test can't find libminc_io.so.5.2.0
> +  '';
>    doCheck = true;
>  
>    meta = with stdenv.lib; {

Could you also add a `license = licenses.free;` field for this package too while you're at it?
