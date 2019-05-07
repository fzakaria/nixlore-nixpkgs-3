From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackertyper: init at 1.1
Date: Tue, 07 May 2019 09:19:55 +0000
Message-ID: <56401.rc281543708@nixpkgs.nixlore.dev>
In-Reply-To: <56401.patch.13835a5a4ca2@nixpkgs.nixlore.dev>
References: <56401@nixpkgs.nixlore.dev> <56401.patch.13835a5a4ca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56401#discussion_r281543708
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hackertyper/default.nix b/pkgs/tools/misc/hackertyper/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/hackertyper -v
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A C rewrite of hackertyper.net";
> +    homepage = https://github.com/Hurricane996/Hackertyper;

We probably will remove the unquoted url syntax in the near future: NixOS/rfcs#45
And sorry for the delay, I didn't get a notification when you force pushed. Can you ping me with @Lassulus after the next push and I will merge this :)
