From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcrcon: init at 0.0.5
Date: Mon, 29 May 2017 21:40:07 +0000
Message-ID: <26215.rc118988317@nixpkgs.nixlore.dev>
In-Reply-To: <26215.rc118978582@nixpkgs.nixlore.dev>
References: <26215@nixpkgs.nixlore.dev> <26215.rc118978582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26215#discussion_r118988317
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mcrcon/default.nix b/pkgs/tools/networking/mcrcon/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -m 755 mcrcon $out/bin
> +  '';
> +
> +  phases = "unpackPhase buildPhase installPhase fixupPhase";

@dermetfan disabling problematic phases as necessary is more robust, generally.
