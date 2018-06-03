From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] schema2ldif: Init at 1.3
Date: Sun, 03 Jun 2018 19:28:31 +0000
Message-ID: <41424.rc192599897@nixpkgs.nixlore.dev>
In-Reply-To: <41424.patch.f569a0a684f0@nixpkgs.nixlore.dev>
References: <41424@nixpkgs.nixlore.dev> <41424.patch.f569a0a684f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41424#discussion_r192599897
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/schema2ldif/default.nix b/pkgs/tools/text/schema2ldif/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    gzip -c man/schema2ldif.1 > $out/share/man/man1/schema2ldif.1.gz
> +    gzip -c man/ldap-schema-manager.1 > $out/share/man/man1/ldap-schema-manager.1.gz
> +
> +    wrapProgram $out/bin/schema2ldif \
> +       --prefix PERL5PATH : "${stdenv.lib.makePerlPath [ perlPackages.GetoptLong perlPackages.PodUsage ]}"
> +  '';
> +
> +  meta = {

`meta = with stdenv.lib; {` to fix eval error
