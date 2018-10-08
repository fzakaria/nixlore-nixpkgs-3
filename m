From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse: 4.4.4 -> 5.3.0
Date: Mon, 08 Oct 2018 19:44:34 +0000
Message-ID: <35213.c427956525@nixpkgs.nixlore.dev>
In-Reply-To: <35213@nixpkgs.nixlore.dev>
References: <35213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35213#issuecomment-427956525
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.. I noticed some things aren't working. I'll check some BLAS-related build options tomorrow, could be related to those.

On October 8, 2018 5:02:01 PM GMT+03:00, Thomas Tuegel <notifications@github.com> wrote:
>ttuegel commented on this pull request.
>
>
>
>>    };
>
>+  dontUseCmakeConfigure = true;
>
>What is the dependency on `cmake` for if not calling `cmake`?
>
>>    NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.isDarwin "
>-DNTIMER";
>
>-  postInstall = ''
>-    # Build and install shared library
>+  buildPhase = ''
>
>Please invoke the pre- and post-phase hooks in a custom phase, i.e.
>```.nix
>{
>buildPhase = ''
>  runHook preBuild
>
>  # ...
>
>  runHook postBuild
>'';
>}
>```
>Other packages' setup hooks can add steps to the pre- and post-phase
>hooks which will not run otherwise. The same comment applies to
>`installPhase` below.
