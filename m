From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htmlbeautifier: init at 1.3.1
Date: Sun, 07 Jun 2020 21:43:30 +0000
Message-ID: <87928.rc436404622@nixpkgs.nixlore.dev>
In-Reply-To: <87928.patch.7e91825e09a0@nixpkgs.nixlore.dev>
References: <87928@nixpkgs.nixlore.dev> <87928.patch.7e91825e09a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87928#discussion_r436404622
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/htmlbeautifier/default.nix b/pkgs/development/web/htmlbeautifier/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  passthru.updateScript = bundlerUpdateScript "htmlbeautifier";
> +
> +  meta = with lib; {
> +    description = "A normaliser/beautifier for HTML that also understands embedded Ruby, ideal for tidying up Rails templates";
> +    homepage = "https://github.com/threedaymonk/htmlbeautifier";
> +    license = licenses.mit;
> +    platforms = platforms.linux;

This should probably be `ruby.meta.platforms`, since it's pure Ruby code and should run everywhere Ruby does?
