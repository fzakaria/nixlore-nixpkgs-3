From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcstar: init at 1.7.2 + perl package dependencies
Date: Tue, 14 Jul 2020 09:12:20 +0000
Message-ID: <83021.rc454216664@nixpkgs.nixlore.dev>
In-Reply-To: <83021.rc453787241@nixpkgs.nixlore.dev>
References: <83021@nixpkgs.nixlore.dev> <83021.rc453787241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83021#discussion_r454216664
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gcstar/default.nix b/pkgs/applications/misc/gcstar/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  postFixup = ''
> +
> +    wrapProgram $out/bin/gcstar --prefix PERL5LIB : $PERL5LIB
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://gitlab.com/Kerenoc/GCstar";
> +    description = "A general purpose collection manager";

The default desktop file has the "Category" office, so no patching is needed.
