From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrome-export: init at 2.0.2
Date: Mon, 17 Jun 2019 21:00:01 +0000
Message-ID: <63371.rc294515214@nixpkgs.nixlore.dev>
In-Reply-To: <63371.patch.b20cdceaecbe@nixpkgs.nixlore.dev>
References: <63371@nixpkgs.nixlore.dev> <63371.patch.b20cdceaecbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63371#discussion_r294515214
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/chrome-export/default.nix b/pkgs/tools/misc/chrome-export/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    bash test/run_tests $out/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = ''Scripts to convert Google Chrome's bookmarks and history to

Please keep ``description`` one line only. Use ``longDescription`` to extend the meta.description to more lines if needed.
