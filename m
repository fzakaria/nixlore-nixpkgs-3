From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailcatcher: init at 0.6.5
Date: Sat, 01 Jul 2017 23:19:56 +0000
Message-ID: <27024.rc125170713@nixpkgs.nixlore.dev>
In-Reply-To: <27024.patch.19cd9f557fa5@nixpkgs.nixlore.dev>
References: <27024@nixpkgs.nixlore.dev> <27024.patch.19cd9f557fa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27024#discussion_r125170713
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/mailcatcher/default.nix b/pkgs/development/web/mailcatcher/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    makeWrapper ${env}/bin/mailcatcher $out/bin/mailcatcher
> +    makeWrapper ${env}/bin/catchmail $out/bin/catchmail
> +  '';
> +
> +  meta = with lib; {
> +    description = "Catches mail and serves it through a dream";

I assume you got the description from upstream, but I'd rather see something with any meaning. The name already says that it catches mail, so please make the words count in the description.
