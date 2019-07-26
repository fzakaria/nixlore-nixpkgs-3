From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.PyGithub: 1.36 -> 1.43.8
Date: Fri, 26 Jul 2019 20:14:11 +0000
Message-ID: <65262.rc307894657@nixpkgs.nixlore.dev>
In-Reply-To: <65262.patch.8d6e358ce563@nixpkgs.nixlore.dev>
References: <65262@nixpkgs.nixlore.dev> <65262.patch.8d6e358ce563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65262#discussion_r307894657
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deprecated/default.nix b/pkgs/development/python-modules/deprecated/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  propagatedBuildInputs = [ wrapt ];
> +  checkInputs = [ pytest ];
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/tantale/deprecated";
> +    description = "Python @deprecated decorator to deprecate old python classes, functions or methods";
> +    platforms = platforms.all;
> +    license = licenses.mit;
> +  };

I think you need to add `maintainers = with maintainers; [ tilpner];` here
