From: "milibopp" <milibopp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jugglinglab: init at 1.2
Date: Fri, 15 May 2020 13:24:11 +0000
Message-ID: <87875.rc425798915@nixpkgs.nixlore.dev>
In-Reply-To: <87875.patch.b94e8cc448e1@nixpkgs.nixlore.dev>
References: <87875@nixpkgs.nixlore.dev> <87875.patch.b94e8cc448e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87875#discussion_r425798915
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/jugglinglab/default.nix b/pkgs/tools/misc/jugglinglab/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    makeWrapper ${jre}/bin/java $out/bin/jugglinglab \
> +      --add-flags "-jar $out/lib/JugglingLab.jar"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +      description = "A program to visualize different juggling pattens";
> +      license = licenses.gpl2;
> +      maintainers = with maintainers; [ wnklmnn ];

Please add `meta.platforms` for binary caching, have a look at [nixpkgs manual sec. 7.1. Standard meta-attributes](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes) for reference.
