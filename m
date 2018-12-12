From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intelmetool: init at 4.8.1
Date: Wed, 12 Dec 2018 09:00:25 +0000
Message-ID: <51679.rc240927311@nixpkgs.nixlore.dev>
In-Reply-To: <51679.patch.bc4c3e5cb915@nixpkgs.nixlore.dev>
References: <51679@nixpkgs.nixlore.dev> <51679.patch.bc4c3e5cb915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51679#discussion_r240927311
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/intelmetool/default.nix b/pkgs/tools/misc/intelmetool/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp util/intelmetool/intelmetool $out/bin
> +    '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Dump interesting things about Management Engine even if hidden `C`";

I think we can drop the `C` -- it doesn't make much sense in this context.
