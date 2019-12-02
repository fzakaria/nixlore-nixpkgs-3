From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] gawkextlib: init at unstable
Date: Mon, 02 Dec 2019 04:33:07 +0000
Message-ID: <51721.rc352417047@nixpkgs.nixlore.dev>
In-Reply-To: <51721.rc352399444@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev> <51721.rc352399444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721#discussion_r352417047
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
> @@ -0,0 +1,97 @@
> [...]
> +        mkdir -p $out/lib
> +        cp ./.libs/* $out/lib
> +        runHook postInstall
> +      '';
> +
> +      # Needed for some tests
> +      preCheck = ''
> +        AWKLIBPATH=${gawk}/lib/gawk

Maybe you can use gawklibpath_append? (should be available after you source `@gawk@/etc/profile.d/gawk.sh`, need to set `gawk` attribute for `@gawk@` to work)
It looks like it will not work with set -u, though. You might need to do
```
    local oldOpts="-u"
    shopt -qo nounset || oldOpts="+u"
    set +u

    set "$oldOpts"
```
or just reimplement the same thing in our setupHook.
