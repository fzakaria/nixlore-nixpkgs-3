From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dkimpy: init -> 0.6.1
Date: Wed, 19 Apr 2017 16:44:25 +0000
Message-ID: <25021.rc112254641@nixpkgs.nixlore.dev>
In-Reply-To: <25021.rc112233069@nixpkgs.nixlore.dev>
References: <25021@nixpkgs.nixlore.dev> <25021.rc112233069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25021#discussion_r112254641
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/dkimpy/default.nix b/pkgs/tools/security/dkimpy/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  postInstall = ''
> +    mkdir -p $out/bin $out/libexec
> +    mv $out/bin/*.py $out/libexec
> +    makeWrapper "$out/libexec/dkimverify.py" $out/bin/dkimverify
> +    makeWrapper "$out/libexec/dkimsign.py" $out/bin/dkimsign
> +    makeWrapper "$out/libexec/arcverify.py" $out/bin/arcverify
> +    makeWrapper "$out/libexec/arcsign.py" $out/bin/arcsign
> +    makeWrapper "$out/libexec/dknewkey.py" $out/bin/dknewkey

Ok thanks for the explanation, that makes sense, let's leave it this way then.
