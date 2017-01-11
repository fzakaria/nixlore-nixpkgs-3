From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latex2html: init at 2016
Date: Wed, 11 Jan 2017 11:46:41 +0000
Message-ID: <21802.rc95563056@nixpkgs.nixlore.dev>
In-Reply-To: <21802.patch.0f40d2dea322@nixpkgs.nixlore.dev>
References: <21802@nixpkgs.nixlore.dev> <21802.patch.0f40d2dea322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21802#discussion_r95563056
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/latex2html/default.nix b/pkgs/tools/misc/latex2html/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +# https://github.com/Homebrew/homebrew-core/blob/21834573f690407d34b0bbf4250b82ec38dda4d6/Formula/latex2html.rb
> +
> +stdenv.mkDerivation rec {
> +  name = "latex2html-${version}";
> +  version = "2016";
> +
> +  src = fetchurl {
> +    url = http://mirrors.ctan.org/support/latex2html/latex2html-2016.tar.gz;

nitpick:

```
url = "http://mirrors.ctan.org/support/latex2html/latex2html-${version}.tar.gz;"
```
