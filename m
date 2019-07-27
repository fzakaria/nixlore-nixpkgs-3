From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Sat, 27 Jul 2019 23:55:28 +0000
Message-ID: <65283.rc307980879@nixpkgs.nixlore.dev>
In-Reply-To: <65283.rc307962530@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.rc307962530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r307980879
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/x2goserver/default.nix b/pkgs/applications/networking/remote/x2goserver/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    ln -sf ${nx-libs}/bin/nxagent $out/bin/x2goagent
> +    for i in $out/sbin/x2go* $out/lib/x2go/libx2go*pl \
> +      $(find $out/bin -type f) $(ls $out/lib/x2go/x2go* | grep -v x2gocheckport)
> +    do
> +      substituteInPlace $i --replace '/etc/x2go' "$out/etc/x2go"
> +      wrapProgram $i \
> +        --prefix PATH : ${lib.makeBinPath binaryDeps} \
> +        --set PERL5LIB "${with perlPackages; makePerlPath

`makeFullPerlPath` was indeed what I wanted.
Splitting the dependencies further seems a bit infeasible though, there are 20+ scripts in lib/x2go and 30+ in /bin, and they call each other indiscriminately. That makes for a lot of individual patches, and I don't see a way to find out the per-script requirements anyway.
