From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init subdl package
Date: Fri, 29 Dec 2017 03:46:54 +0000
Message-ID: <33088.rc159022920@nixpkgs.nixlore.dev>
In-Reply-To: <33088.patch.4b481684b18c@nixpkgs.nixlore.dev>
References: <33088@nixpkgs.nixlore.dev> <33088.patch.4b481684b18c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33088#discussion_r159022920
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/subdl/default.nix b/pkgs/applications/video/subdl/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "alexanderwink";
> +    repo = "subdl";
> +    rev = "4cf5789b11f0ff3f863b704b336190bf968cd471";
> +    sha256 = "0kmk5ck1j49q4ww0lvas2767kwnzhkq0vdwkmjypdx5zkxz73fn8";
> +  };
> +
> +  meta = {

Nitpick: `stdenv.lib` could be omitted if `meta` was defined with `stdenv.lib`:

```
meta = with stdenv.lib; {
  license = licenses.gpl3;
};
```
