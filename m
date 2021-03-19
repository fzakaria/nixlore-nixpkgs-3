From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt-trim: Init at 2020-02-26
Date: Fri, 19 Mar 2021 08:04:59 +0000
Message-ID: <81110.rc597474091@nixpkgs.nixlore.dev>
In-Reply-To: <81110.patch.a8851a396112@nixpkgs.nixlore.dev>
References: <81110@nixpkgs.nixlore.dev> <81110.patch.a8851a396112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81110#discussion_r597474091
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mutt-trim/default.nix b/pkgs/applications/networking/mailreaders/mutt-trim/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  propagatedBuildInputs = [ perl ];
> +
> +  buildPhase = null;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin/
> +    cp -v mutt-trim $out/bin/
> +    chmod +x $out/bin/mutt-trim

https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
