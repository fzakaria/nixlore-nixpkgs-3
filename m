From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Thu, 01 Aug 2019 21:40:14 +0000
Message-ID: <65397.rc309908376@nixpkgs.nixlore.dev>
In-Reply-To: <65397.patch.e39d7fab273e@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.patch.e39d7fab273e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r309908376
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/sympa/default.nix b/pkgs/servers/mail/sympa/default.nix
> @@ -0,0 +1,120 @@
> [...]
> +    done
> +
> +    wrapProgram "$out/bin/wwsympa.fcgi" \
> +      --prefix PERL5LIB : "$PERL5LIB"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Sympa is an open source mailing list manager";

> Don’t include a period at the end. Don’t include newline characters. Capitalise the first character. For brevity, don’t repeat the name of package — just describe what it does.
