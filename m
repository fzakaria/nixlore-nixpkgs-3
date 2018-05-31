From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.tensorflow: wheel version
Date: Thu, 31 May 2018 07:55:12 +0000
Message-ID: <41259.c393443813@nixpkgs.nixlore.dev>
In-Reply-To: <41259@nixpkgs.nixlore.dev>
References: <41259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41259#issuecomment-393443813
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed. In master no fixup is done on darwin; i've updated the commit as
you suggest.

On Thu, May 31, 2018 at 9:21 AM, Jörg Thalheim <notifications@github.com>
wrote:

> *@Mic92* commented on this pull request.
> ------------------------------
>
> In pkgs/development/python-modules/tensorflow/bin.nix
> <https://github.com/NixOS/nixpkgs/pull/41259#discussion_r192008608>:
>
> > +  # Note that we need to run *after* the fixup phase because the
> +  # libraries are loaded at runtime. If we run in preFixup then
> +  # patchelf --shrink-rpath will remove the cuda libraries.
> +  postFixup = let
> +    rpath = stdenv.lib.makeLibraryPath
> +      (if cudaSupport then
> +        [ stdenv.cc.cc.lib zlib cudatoolkit_joined cudnn
> +          nvidia_x11 ]
> +      else
> +        [ stdenv.cc.cc.lib zlib ]
> +      );
> +  in
> +  ''
> +    rrPath="$out/${python.sitePackages}/tensorflow/:${rpath}"
> +    internalLibPath="$out/${python.sitePackages}/tensorflow/python/_pywrap_tensorflow_internal.so"
> +    find $out -name '*.so' -exec patchelf --set-rpath "$rrPath" {} \;
>
> patchelf is also linux only so the whole find commands needs to be made
> conditional.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/41259#discussion_r192008608>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AABsY6k9s-WemyqkUMqcE9DhZEldVr8Uks5t35n1gaJpZM4UTa2q>
> .
>
