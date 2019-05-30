From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conmon: 0.0.1pre52_6905a4d -> 0.2.0
Date: Thu, 30 May 2019 08:25:55 +0000
Message-ID: <62213.rc288902212@nixpkgs.nixlore.dev>
In-Reply-To: <62213.rc288750633@nixpkgs.nixlore.dev>
References: <62213@nixpkgs.nixlore.dev> <62213.rc288750633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62213#discussion_r288902212
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/conmon/default.nix b/pkgs/applications/virtualization/conmon/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  buildInputs = [ glib systemd ] ++
> +                stdenv.lib.optionals (glibc != null) [ glibc glibc.static ];
> +
> +  makeFlags = [ "LDFLAGS=${ldflags}" ];
> +
> +  installPhase = "install -Dm755 bin/${project} $out/bin/${project}${flavor}";
> +
> +  meta = with import <nixpkgs/lib>; {

Yes I totally agree. Changed it as adapted.
