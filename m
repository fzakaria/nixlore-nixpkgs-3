From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailcatcher: init at 0.6.5
Date: Sun, 02 Jul 2017 16:54:04 +0000
Message-ID: <27024.rc125187626@nixpkgs.nixlore.dev>
In-Reply-To: <27024.rc125170713@nixpkgs.nixlore.dev>
References: <27024@nixpkgs.nixlore.dev> <27024.rc125170713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27024#discussion_r125187626
X-GitHub-Login: zarelit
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

At first I wrote "Local SMTP server that shows emails in a web interface", then I looked for other distros' description but the only thing I could find was the AUR, which uses the upstream description. Also I think that "serves it through a dream" is not really helpful for search.
I would like to find a better wording for "Local SMTP server that shows emails in a web interface", any suggestion?
