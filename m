From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mht2htm: init at 1.8.1.35
Date: Tue, 31 Oct 2017 10:27:34 +0000
Message-ID: <31020.rc147948471@nixpkgs.nixlore.dev>
In-Reply-To: <31020.rc147929284@nixpkgs.nixlore.dev>
References: <31020@nixpkgs.nixlore.dev> <31020.rc147929284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31020#discussion_r147948471
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mht2htm/default.nix b/pkgs/tools/misc/mht2htm/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    runHook preBuild
> +    lazbuild --lazarusdir=${lazarus}/share/lazarus mht2htmcl.lpi
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 mht2htmcl $out/bin/mth2htmcl

> The binary is actually called mht2htmcl?

Yes...

> Also, isn't there a README or COPYING to copy into $out/share/doc/mht2htmcl

Good point.
