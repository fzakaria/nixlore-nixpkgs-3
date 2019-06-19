From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framac: 18 -> 19 and update why3
Date: Wed, 19 Jun 2019 18:35:24 +0000
Message-ID: <63494.rc295446441@nixpkgs.nixlore.dev>
In-Reply-To: <63494.rc295264305@nixpkgs.nixlore.dev>
References: <63494@nixpkgs.nixlore.dev> <63494.rc295264305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63494#discussion_r295446441
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/why3/with_provers.nix b/pkgs/applications/science/logic/why3/with_provers.nix
> @@ -0,0 +1,19 @@
> [...]
> +    mkdir -p $out/share/why3/
> +    why3 config --detect-provers -C $out/share/why3/why3.conf
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    makeWrapper ${why3}/bin/why3 $out/bin/why3 --set WHY3CONFIG $out/share/why3/why3.conf
> +  '';

Oh, I didn't notice that flag! That sounds way better.
