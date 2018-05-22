From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] form: init at 4.2.0
Date: Tue, 22 May 2018 16:51:59 +0000
Message-ID: <40693.rc189975820@nixpkgs.nixlore.dev>
In-Reply-To: <40693.patch.5b71c8637094@nixpkgs.nixlore.dev>
References: <40693@nixpkgs.nixlore.dev> <40693.patch.5b71c8637094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40693#discussion_r189975820
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/form/default.nix b/pkgs/applications/science/math/form/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  name = "form-${version}";
> +
> +  src = fetchurl {
> +    url = "https://github.com/vermaseren/form/releases/download/v4.2.0/form-4.2.0.tar.gz";
> +    sha256 = "19528aphn4hvm151lyyhd7wz0bp2s3rla8jv6s7d8jwfp5ljzysm";
> +  };
> +
> +  meta = {

If you write `meta = with stdenv.lib; {` here you don't need to repeat this 3 times below.
