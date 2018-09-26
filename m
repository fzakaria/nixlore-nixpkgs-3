From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] abi-compliance-checker: init at 2.3
Date: Wed, 26 Sep 2018 20:47:56 +0000
Message-ID: <47408.rc220718012@nixpkgs.nixlore.dev>
In-Reply-To: <47408.patch.f41c55b2ca34@nixpkgs.nixlore.dev>
References: <47408@nixpkgs.nixlore.dev> <47408.patch.f41c55b2ca34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47408#discussion_r220718012
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/vtable-dumper/default.nix b/pkgs/development/tools/misc/vtable-dumper/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  buildPhase = ''
> +    make prefix=$out all
> +  '';
> +
> +  installPhase = ''
> +    make prefix=$out install
> +  '';
> +

Could you add `makeFlags = [ "prefix=$(out)" ];` and delete the phases? (`all` is the default target of vtable-dumper.)
