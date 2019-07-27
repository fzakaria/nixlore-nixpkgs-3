From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Sat, 27 Jul 2019 23:58:29 +0000
Message-ID: <65283.rc307980917@nixpkgs.nixlore.dev>
In-Reply-To: <65283.patch.1eb8f58130ff@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.patch.1eb8f58130ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r307980917
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/x2goserver/default.nix b/pkgs/applications/networking/remote/x2goserver/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    for i in $out/sbin/x2go* $(find $out/bin -type f) \
> +      $(ls $out/lib/x2go/x2go* | grep -v x2gocheckport)
> +    do
> +      wrapProgram $i \
> +        --prefix PATH : ${lib.makeBinPath binaryDeps} \
> +        --set PERL5LIB "${perlPackages.makeFullPerlPath perlDeps}:$out"
> +    done
> +    # We're patching @INC of the setgid wrapper, because we can't mix

Worth a look, I couldn't find a way to make wrapProgram (for PERL5LIB) and security.wrappers (for setgid x2go) work together. Luckily this is isolated to this single wrapper, so we can just patch the `@INC` in.
