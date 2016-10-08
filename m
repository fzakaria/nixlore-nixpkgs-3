From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudolikeaboss: init at 0.2.1
Date: Sat, 08 Oct 2016 02:20:58 +0000
Message-ID: <19341.rc82493259@nixpkgs.nixlore.dev>
In-Reply-To: <19341.rc82493187@nixpkgs.nixlore.dev>
References: <19341@nixpkgs.nixlore.dev> <19341.rc82493187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19341#discussion_r82493259
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sudolikeaboss/default.nix b/pkgs/tools/security/sudolikeaboss/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  postInstall = ''
> +    install_name_tool -delete_rpath $out/lib -add_rpath $bin $bin/bin/sudolikeaboss
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    inherit version;
> +    homepage = https://github.com/ravenac95/sudolikeaboss;

Changed :)
