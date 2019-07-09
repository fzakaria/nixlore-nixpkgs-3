From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakounePlugins.kak-ansi: init at 0.2.1
Date: Tue, 09 Jul 2019 20:05:19 +0000
Message-ID: <64310.rc301769984@nixpkgs.nixlore.dev>
In-Reply-To: <64310@nixpkgs.nixlore.dev>
References: <64310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64310#discussion_r301769984
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins.nix b/pkgs/applications/editors/kakoune/plugins.nix
> @@ -1,5 +1,42 @@
> [...]
> +        /^declare-option.* ansi_filter /,/^}/d
> +      ' rc/ansi.kak >$out/share/kak/autoload/plugins/ansi.kak
> +    '';
> +
> +    meta = with stdenv.lib; {
> +      description = "Kakoune support for rendering ANSI code.";
> +      homepage = "https://github.com/eraserhd/kak-ansi";
> +      license = licenses.publicDomain;

I don’t see a license statement upstream. I realise this is your software, but there should still be some indication of the license that isn’t just the fact that you wrote the Nix package.
