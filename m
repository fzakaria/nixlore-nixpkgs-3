From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfsandwich: init at 0.1.7
Date: Tue, 19 Mar 2019 13:42:36 +0000
Message-ID: <57869.rc266891475@nixpkgs.nixlore.dev>
In-Reply-To: <57869.patch.4358c3d216ec@nixpkgs.nixlore.dev>
References: <57869@nixpkgs.nixlore.dev> <57869.patch.4358c3d216ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57869#discussion_r266891475
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/pdfsandwich/default.nix b/pkgs/tools/typesetting/pdfsandwich/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    mkdir -p $out/man/man1
> +    cp -p pdfsandwich.1.gz $out/man/man1
> +  '';
> +
> +meta = with stdenv.lib; {
> +    description = "OCR tool for scanned PDFs";
> +    homepage = http://www.tobias-elze.de/pdfsandwich/;
> +    license = stdenv.lib.licenses.gpl2;

`stdenv.lib.` not needed since you have `with stdenv.lib;` above
