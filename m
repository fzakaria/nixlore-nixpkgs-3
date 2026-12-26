From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-session: fix build with flit_core 4.2.0
Date: Sat, 26 Dec 2026 20:21:36 +0000
Message-ID: <607713.rc5062621658@nixpkgs.nixlore.dev>
In-Reply-To: <607713.rc5062598666@nixpkgs.nixlore.dev>
References: <607713@nixpkgs.nixlore.dev> <607713.rc5062598666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607713#discussion_r5062621658
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-session/default.nix b/pkgs/development/python-modules/flask-session/default.nix
> @@ -23,18 +23,23 @@
> [...]
> +    tag = finalAttrs.version;
>      hash = "sha256-QLtsM0MFgZbuLJPLc5/mUwyYc3bYxildNKNxOF8Z/3Y=";
>    };
> 
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'flit_core<4' 'flit_core'
> +  '';

Thanks! I just tried `pythonRelaxDeps` which didn't work
