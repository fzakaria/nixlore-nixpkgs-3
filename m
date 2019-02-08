From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] excelCompare: init at 0.6.1
Date: Fri, 08 Feb 2019 23:47:15 +0000
Message-ID: <55434.rc255269529@nixpkgs.nixlore.dev>
In-Reply-To: <55434.patch.b66a76de9ecb@nixpkgs.nixlore.dev>
References: <55434@nixpkgs.nixlore.dev> <55434.patch.b66a76de9ecb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55434#discussion_r255269529
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/excelCompare/default.nix b/pkgs/tools/text/excelCompare/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    cp -r bin $out/bin
> +    chmod 555 $out/bin/excel_cmp
> +    mv $out/bin/excel_cmp $out/bin/excel_cmp.sh
> +    makeWrapper $out/bin/excel_cmp.sh $out/bin/excel_cmp \
> +      --prefix PATH : ${lib.makeBinPath [ jdk ]}

you don't need to rename excel_cmp before wrapping: `wrapProgram` is an equivalent of `makeWrapper` which wraps in place.
But reading the script it would be better to use the approach of https://nixos.org/nixpkgs/manual/#sec-language-java
that is:
* put all jars in $out/share/excel-cmp
* wrap java exactly as they do in the example, setting the class path to $out/share/excel-cmp/*
