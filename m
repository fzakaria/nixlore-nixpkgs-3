From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.moderngl: init at 5.5.0
Date: Mon, 28 Jan 2019 08:30:59 +0000
Message-ID: <54737.rc251316321@nixpkgs.nixlore.dev>
In-Reply-To: <54737.patch.f5bcd5cbbc4a@nixpkgs.nixlore.dev>
References: <54737@nixpkgs.nixlore.dev> <54737.patch.f5bcd5cbbc4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54737#discussion_r251316321
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/moderngl/default.nix b/pkgs/development/python-modules/moderngl/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  disabled = !isPy3k;
> +
> +  propagatedBuildInputs = [ libGLU_combined libX11 ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/cprogrammer1994/ModernGL;
> +    description = "ModernGL: High performance rendering for Python 3";

```suggestion
    description = "High performance rendering for Python 3";
```
See https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes.
